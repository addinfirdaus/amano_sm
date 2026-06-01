class UserModel {

  final String nik;
  final String nama;
  final String bagian;
  final String jabatan;
  final String email;

  UserModel({
    required this.nik,
    required this.nama,
    required this.bagian,
    required this.jabatan,
    required this.email,
  });

  factory UserModel.fromJson(
      Map<String, dynamic> json) {

    return UserModel(
      nik: json['nik'] ?? '',
      nama: json['nama'] ?? '',
      bagian: json['bagian'] ?? '',
      jabatan: json['jabatan'] ?? '',
      email: json['email'] ?? '',
    );
  }
}