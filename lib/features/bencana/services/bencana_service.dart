import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sibena_web/features/bencana/models/bencana_model.dart';

class BencanaService {
  static const String url = 'http://127.0.0.1:8000/api/bencana';

  static Future<List<Bencana>> fetchBencana() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List jsonData = json.decode(response.body);
      return jsonData.map((e) => Bencana.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data bencana');
    }
  }

  static Future<void> tambahBencana({
    required String jenisBencana,
    required String lokasi,
    required String tanggal,
    required String tingkatKeparahan,
    required String deskripsi,
  }) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: json.encode({
        'jenis_bencana': jenisBencana,
        'lokasi': lokasi,
        'tanggal': tanggal,
        'tingkat_keparahan': tingkatKeparahan,
        'deskripsi': deskripsi,
      }),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Gagal menambahkan bencana');
    }
  }

  static Future<void> updateBencana({
    required int id,
    required String jenisBencana,
    required String lokasi,
    required String tanggal,
    required String tingkatKeparahan,
    required String deskripsi,
  }) async {
    final response = await http.put(
      Uri.parse('$url/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: json.encode({
        'jenis_bencana': jenisBencana,
        'lokasi': lokasi,
        'tanggal': tanggal,
        'tingkat_keparahan': tingkatKeparahan,
        'deskripsi': deskripsi,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal update bencana');
    }
  }

  static Future<void> deleteBencana(int id) async {
    final response = await http.delete(
      Uri.parse('$url/$id'),
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus bencana');
    }
  }
}
