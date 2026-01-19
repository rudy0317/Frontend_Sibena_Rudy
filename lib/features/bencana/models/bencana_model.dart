class Bencana {
  final int id;
  final String jenisBencana;
  final String lokasi;
  final String tanggal;
  final String tingkatKeparahan;
  final String deskripsi;

  Bencana({
    required this.id,
    required this.jenisBencana,
    required this.lokasi,
    required this.tanggal,
    required this.tingkatKeparahan,
    required this.deskripsi,
  });

  factory Bencana.fromJson(Map<String, dynamic> json) {
    return Bencana(
      id: json['id'],
      jenisBencana: json['jenis_bencana'],
      lokasi: json['lokasi'],
      tanggal: json['tanggal'],
      tingkatKeparahan: json['tingkat_keparahan'],
      deskripsi: json['deskripsi'],
    );
  }
}
