import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sibena_web/features/bencana/models/bencana_model.dart';
import 'package:sibena_web/features/bencana/services/bencana_service.dart';
import 'package:sibena_web/features/bencana/widgets/bencana_form.dart';

class BencanaEditPage extends StatefulWidget {
  final Bencana bencana;

  const BencanaEditPage({super.key, required this.bencana});

  @override
  State<BencanaEditPage> createState() => _BencanaEditPageState();
}

class _BencanaEditPageState extends State<BencanaEditPage> {
  bool _loading = false;

  Future<void> _handleSubmit(BencanaFormValue value) async {
    setState(() => _loading = true);

    try {
      await BencanaService.updateBencana(
        id: widget.bencana.id,
        jenisBencana: value.jenis,
        lokasi: value.lokasi,
        tanggal: DateFormat('yyyy-MM-dd').format(value.tanggal),
        tingkatKeparahan: value.keparahan,
        deskripsi: value.deskripsi,
      );

      if (!mounted) return;
      Navigator.pop(context, 'updated');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Bencana',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Edit Data Bencana',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Ubah informasi bencana yang sudah tercatat',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      BencanaForm(
                        loading: _loading,
                        submitLabel: 'Simpan Perubahan',
                        initialJenis: widget.bencana.jenisBencana,
                        initialLokasi: widget.bencana.lokasi,
                        initialTanggal: DateTime.parse(widget.bencana.tanggal),
                        initialKeparahan: widget.bencana.tingkatKeparahan,
                        initialDeskripsi: widget.bencana.deskripsi,
                        onSubmit: _handleSubmit,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
