import 'package:flutter/material.dart';
import 'package:sibena_web/core/theme/app_colors.dart';
import 'package:sibena_web/core/theme/spacing.dart';
import 'package:sibena_web/features/bencana/models/bencana_model.dart';
import 'package:sibena_web/features/bencana/services/bencana_service.dart';
import 'package:sibena_web/features/bencana/pages/bencana_edit_page.dart';
import 'package:sibena_web/shared/widgets/severity_badge.dart';
import 'package:sibena_web/shared/widgets/app_snackbar.dart';

class BencanaDetailPage extends StatefulWidget {
  final Bencana bencana;

  const BencanaDetailPage({super.key, required this.bencana});

  @override
  State<BencanaDetailPage> createState() => _BencanaDetailPageState();
}

class _BencanaDetailPageState extends State<BencanaDetailPage> {
  bool _deleting = false;

  Widget _infoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: Spacing.xs),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Future<void> _goToEdit() async {
    final String? result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => BencanaEditPage(bencana: widget.bencana),
      ),
    );

    if (!mounted) return;

    if (result == 'updated') {
      Navigator.pop(context, 'updated');
    }
  }

  Future<void> _deleteBencana() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Bencana'),
        content: const Text('Data bencana ini akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: AppColors.berat),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _deleting = true);

    try {
      await BencanaService.deleteBencana(widget.bencana.id);

      if (!mounted) return;


      Navigator.pop(context, 'deleted');
    } catch (e) {
      if (!mounted) return;

      AppSnackbar.error(context, e.toString());
    } finally {
      if (mounted) {
        setState(() => _deleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bencana = widget.bencana;

    return AbsorbPointer(
      absorbing: _deleting,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Detail Bencana',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Edit',
              onPressed: _goToEdit,
            ),
            IconButton(
              icon: _deleting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.delete_outline),
              tooltip: 'Hapus',
              onPressed: _deleting ? null : _deleteBencana,
            ),
          ],
        ),

        // ===== BODY =====
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(Spacing.lg),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Card(
                  elevation: 1.5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(Spacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ===== HEADER =====
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                bencana.jenisBencana,
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            SeverityBadge(level: bencana.tingkatKeparahan),
                          ],
                        ),
                        const SizedBox(height: Spacing.lg),

                        // ===== INFO =====
                        Row(
                          children: [
                            Expanded(
                              child: _infoItem('Lokasi', bencana.lokasi),
                            ),
                            const SizedBox(width: Spacing.md),
                            Expanded(
                              child: _infoItem('Tanggal', bencana.tanggal),
                            ),
                          ],
                        ),

                        const Divider(height: Spacing.xl),

                        // ===== DESKRIPSI =====
                        Text(
                          'Deskripsi',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: Spacing.sm),
                        Text(
                          bencana.deskripsi,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(height: 1.6),
                        ),
                      ],
                    ),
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
