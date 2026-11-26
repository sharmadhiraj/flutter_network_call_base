class User {
  final int id;
  final String name;
  final String email;
  final String avatar;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] as int,
      name: "${json["firstName"]} ${json["lastName"]}",
      email: json["email"] as String,
      avatar: json["image"] as String,
    );
  }

  static List<User> parseList(dynamic list) {
    return (list as List)
        .map((json) => User.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
