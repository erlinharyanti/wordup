class User {
  int? id;
  String name;
  String email;
  String password;
  String? profilePicture;
  String? phone;
  String? gender;
  int totalPoints;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    this.profilePicture,
    this.phone,
    this.gender,
    this.totalPoints = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'profilePicture': profilePicture,
      'phone': phone,
      'gender': gender,
      'totalPoints': totalPoints,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
      profilePicture: map['profilePicture'],
      phone: map['phone'],
      gender: map['gender'],
      totalPoints: map['totalPoints'],
    );
  }
}
