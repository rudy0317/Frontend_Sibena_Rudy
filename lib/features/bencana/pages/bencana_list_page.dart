import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sibena_web/features/bencana/widgets/bencana_card.dart';

import 'package:sibena_web/features/bencana/models/bencana_model.dart';
import 'package:sibena_web/features/bencana/services/bencana_service.dart';
import 'package:sibena_web/features/bencana/pages/bencana_detail_page.dart';
import 'package:sibena_web/features/bencana/pages/bencana_add_page.dart';
import 'package:sibena_web/features/bencana/pages/bencana_edit_page.dart';

import 'package:sibena_web/shared/widgets/empty_state_widget.dart';
import 'package:sibena_web/shared/widgets/error_state_widget.dart';
import 'package:sibena_web/shared/widgets/loading_state_widget.dart';
import 'package:sibena_web/shared/widgets/app_snackbar.dart';

import 'package:sibena_web/core/theme/spacing.dart';

class BencanaListPage extends StatefulWidget {
  const BencanaListPage({super.key});

  @override
  State<BencanaListPage> createState() => _BencanaListPageState();
}

class _BencanaListPageState extends State<BencanaListPage> {
  late Future<List<Bencana>> _futureBencana;

  List<Bencana> _allBencana = [];
  List<Bencana> _filteredBencana = [];

  final TextEditingController _searchCtrl = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _futureBencana = BencanaService.fetchBencana();
    _searchCtrl.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), _applyFilter);
  }

  void _applyFilter() {
    final q = _searchCtrl.text.toLowerCase();

    setState(() {
      if (q.isEmpty) {
        _filteredBencana = _allBencana;
      } else {
        _filteredBencana = _allBencana.where((b) {
          return b.jenisBencana.toLowerCase().contains(q) ||
              b.lokasi.toLowerCase().contains(q);
        }).toList();
      }
    });
  }

  void _refresh() {
    setState(() {
      _futureBencana = BencanaService.fetchBencana();
      _searchCtrl.clear();
    });
  }

  Future<void> _goToAddPage() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const BencanaAddPage()),
    );

    if (!mounted) return;

    if (result == 'created') {
      _refresh();
      AppSnackbar.success(context, 'Data bencana berhasil disimpan');
    }
  }

  Future<void> _goToEditPage(Bencana bencana) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => BencanaEditPage(bencana: bencana),
      ),
    );

    if (!mounted) return;

    if (result == 'updated') {
      _refresh();
      AppSnackbar.warning(context, 'Perubahan berhasil disimpan');
    }
  }

  Future<void> _goToDetailPage(Bencana b) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => BencanaDetailPage(bencana: b),
      ),
    );

    if (!mounted) return;

    if (result == 'deleted') {
      _refresh();
      AppSnackbar.error(context, 'Data berhasil dihapus');
    } else if (result == 'updated') {
      _refresh();
      AppSnackbar.warning(context, 'Perubahan berhasil disimpan');
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _allBencana.isEmpty
              ? 'Daftar Bencana'
              : 'Daftar Bencana (${_filteredBencana.length})',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddPage,
        tooltip: 'Tambah Bencana',
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Bencana>>(
        future: _futureBencana,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingStateWidget(
              message: 'Memuat data bencana...',
            );
          }

          if (snapshot.hasError) {
            return ErrorStateWidget(
              message: 'Gagal memuat data bencana.',
              onRetry: _refresh,
            );
          }

          _allBencana = snapshot.data ?? [];
          _filteredBencana =
              _filteredBencana.isEmpty && _searchCtrl.text.isEmpty
                  ? _allBencana
                  : _filteredBencana;

          if (_allBencana.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.warning_amber_rounded,
              title: 'Belum ada data bencana',
              description:
                  'Tambahkan data bencana untuk mulai monitoring.',
              actionLabel: 'Tambah Bencana',
              onAction: _goToAddPage,
            );
          }

          final isSearching = _searchCtrl.text.isNotEmpty;

          return Column(
            children: [
              /// ===== SEARCH BAR =====
              Padding(
                padding: const EdgeInsets.all(Spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _searchCtrl,
                      decoration: InputDecoration(
                        hintText:
                            'Cari berdasarkan jenis bencana atau lokasi...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: isSearching
                            ? IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  _searchCtrl.clear();
                                  _applyFilter();
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 6),

                    /// ===== RESULT COUNT =====
                    Text(
                      isSearching
                          ? 'Menampilkan ${_filteredBencana.length} dari ${_allBencana.length} data'
                          : 'Menampilkan ${_allBencana.length} data',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),

              /// ===== LIST =====
              Expanded(
                child: _filteredBencana.isEmpty
                    ? const Center(
                        child: Text('Data tidak ditemukan'),
                      )
                    : ListView.separated(
                        padding: EdgeInsets.symmetric(
                          vertical: isSearching
                              ? Spacing.xs
                              : Spacing.sm,
                        ),
                        itemCount: _filteredBencana.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: Spacing.xs),
                        itemBuilder: (context, index) {
                          final b = _filteredBencana[index];

                          return BencanaCard(
                            b: b,
                            onTap: () => _goToDetailPage(b),
                            onEdit: () => _goToEditPage(b),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
