import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sibena_web/features/bencana/services/bencana_service.dart';
import 'package:sibena_web/features/bencana/widgets/bencana_form.dart';

class BencanaAddPage extends StatefulWidget {
  const BencanaAddPage({super.key});

  @override
  State<BencanaAddPage> createState() => _BencanaAddPageState();
}

class _BencanaAddPageState extends State<BencanaAddPage> {
  bool _loading = false;

  Future<void> _handleSubmit(BencanaFormValue value) async {
    setState(() => _loading = true);

    try {
      await BencanaService.tambahBencana(
        jenisBencana: value.jenis,
        lokasi: value.lokasi,
        tanggal: DateFormat('yyyy-MM-dd').format(value.tanggal),
        tingkatKeparahan: value.keparahan,
        deskripsi: value.deskripsi,
      );

      if (!mounted) return;
      Navigator.pop(context, 'created');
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
          'Tambah Bencana',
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
                  child: BencanaForm(
                    initialJenis: '',
                    initialLokasi: '',
                    initialTanggal: DateTime.now(),
                    initialKeparahan: 'Ringan',
                    initialDeskripsi: '',
                    loading: _loading,
                    submitLabel: 'Simpan',
                    onSubmit: _handleSubmit,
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
