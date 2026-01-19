import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BencanaForm extends StatefulWidget {
  final String? initialJenis;
  final String? initialLokasi;
  final DateTime? initialTanggal;
  final String? initialKeparahan;
  final String? initialDeskripsi;

  final bool loading;
  final String submitLabel;
  final void Function(BencanaFormValue value) onSubmit;

  const BencanaForm({
    super.key,
    this.initialJenis,
    this.initialLokasi,
    this.initialTanggal,
    this.initialKeparahan,
    this.initialDeskripsi,
    required this.loading,
    required this.submitLabel,
    required this.onSubmit,
  });

  @override
  State<BencanaForm> createState() => _BencanaFormState();
}

class _BencanaFormState extends State<BencanaForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _jenisController;
  late final TextEditingController _lokasiController;
  late final TextEditingController _tanggalController;
  late final TextEditingController _deskripsiController;

  DateTime? _selectedDate;
  String? _selectedKeparahan;

  late final Map<String, dynamic> _initialSnapshot;
  bool _isDirty = false;

  static const _keparahanLevels = ['Ringan', 'Sedang', 'Berat'];

  @override
  void initState() {
    super.initState();

    _jenisController = TextEditingController(text: widget.initialJenis ?? '');
    _lokasiController = TextEditingController(text: widget.initialLokasi ?? '');
    _deskripsiController =
        TextEditingController(text: widget.initialDeskripsi ?? '');

    _selectedDate = widget.initialTanggal;
    _tanggalController = TextEditingController(
      text: widget.initialTanggal != null
          ? DateFormat('yyyy-MM-dd').format(widget.initialTanggal!)
          : '',
    );

    _selectedKeparahan = widget.initialKeparahan;

    _initialSnapshot = _currentSnapshot();

    _jenisController.addListener(_checkDirty);
    _lokasiController.addListener(_checkDirty);
    _deskripsiController.addListener(_checkDirty);
  }

  Map<String, dynamic> _currentSnapshot() {
    return {
      'jenis': _jenisController.text.trim(),
      'lokasi': _lokasiController.text.trim(),
      'tanggal': _selectedDate?.toIso8601String(),
      'keparahan': _selectedKeparahan,
      'deskripsi': _deskripsiController.text.trim(),
    };
  }

  void _checkDirty() {
    final nowDirty =
        _currentSnapshot().toString() != _initialSnapshot.toString();
    if (nowDirty != _isDirty) {
      setState(() => _isDirty = nowDirty);
    }
  }

  Future<bool> _confirmExit() async {
    if (!_isDirty) return true;

    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Perubahan belum disimpan'),
        content: const Text(
          'Perubahan yang kamu buat belum disimpan. Keluar tanpa menyimpan?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Keluar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    return result == true;
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedKeparahan == null) return;
    if (_selectedDate == null) return;
    if (!_isDirty) return;

    widget.onSubmit(
      BencanaFormValue(
        jenis: _jenisController.text.trim(),
        lokasi: _lokasiController.text.trim(),
        tanggal: _selectedDate!,
        keparahan: _selectedKeparahan!,
        deskripsi: _deskripsiController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isDirty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final shouldExit = await _confirmExit();
        if (!mounted) return;

        if (shouldExit) {
          Navigator.pop(context);
        }
      },
      child: AbsorbPointer(
        absorbing: widget.loading,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _input(_jenisController, 'Jenis Bencana'),
              _input(_lokasiController, 'Lokasi'),
              _tanggalPicker(),
              _keparahanDropdown(),
              _input(
                _deskripsiController,
                'Deskripsi',
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: (!_isDirty || widget.loading) ? null : _handleSubmit,
                child: widget.loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(widget.submitLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _keparahanDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        initialValue: _selectedKeparahan,
        decoration: _decor('Tingkat Keparahan'),
        items: _keparahanLevels
            .map((level) =>
                DropdownMenuItem(value: level, child: Text(level)))
            .toList(),
        onChanged: (v) {
          setState(() {
            _selectedKeparahan = v;
            _checkDirty();
          });
        },
        validator: (v) =>
            v == null ? 'Tingkat keparahan wajib dipilih' : null,
      ),
    );
  }

  Widget _tanggalPicker() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: _tanggalController,
        readOnly: true,
        decoration: _decor(
          'Tanggal',
          suffix: const Icon(Icons.calendar_today),
        ),
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: _selectedDate ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime.now(),
          );

          if (picked != null) {
            setState(() {
              _selectedDate = picked;
              _tanggalController.text =
                  DateFormat('yyyy-MM-dd').format(picked);
              _checkDirty();
            });
          }
        },
        validator: (v) =>
            v == null || v.isEmpty ? 'Tanggal wajib diisi' : null,
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: _decor(label),
        validator: (v) => v == null || v.isEmpty ? '$label wajib diisi' : null,
      ),
    );
  }

  InputDecoration _decor(String label, {Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      suffixIcon: suffix,
      border: const OutlineInputBorder(),
    );
  }
}

/// RESULT VALUE
class BencanaFormValue {
  final String jenis;
  final String lokasi;
  final DateTime tanggal;
  final String keparahan;
  final String deskripsi;

  BencanaFormValue({
    required this.jenis,
    required this.lokasi,
    required this.tanggal,
    required this.keparahan,
    required this.deskripsi,
  });
}
