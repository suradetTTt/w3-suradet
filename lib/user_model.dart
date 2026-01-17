class User {
  final String id;
  final String name;
  final String avatar;
  final String age;
  final String birth;
  final String city;

  User({required this.id, required this.name, required this.avatar, required this.age, required this.birth, required this.city});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(), // ใช้ .toString() เพื่อความปลอดภัย
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
      age: json['age'].toString(),
      birth: json['birthdate'] ?? '',
      city: json['city'] ?? '',
    );
  }
}