class User {
  final int id;
  final String name;
  final String email;
  final String avatar;

  const User(this.id, this.name, this.email, this.avatar);

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      json["id"],
      "${json["firstName"]}  ${json["lastName"]}",
      json["email"],
      json["image"],
    );
  }

  static List<User> parseList(List<dynamic> list) {
    return list.map((i) => User.fromJson(i)).toList();
  }
}
