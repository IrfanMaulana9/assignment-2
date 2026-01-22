class UserModel {
  final int? id;
  final String nama;
  final String nim;
  final String alamat;
  final String noWa;
  final String email;

  UserModel({
    this.id,
    required this.nama,
    required this.nim,
    required this.alamat,
    required this.noWa,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'nim': nim,
      'alamat': alamat,
      'noWa': noWa,
      'email': email,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      nama: map['nama'],
      nim: map['nim'],
      alamat: map['alamat'],
      noWa: map['noWa'],
      email: map['email'],
    );
  }
}
