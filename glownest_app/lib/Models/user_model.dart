class UserModel {
  final String? id;
  String name;
  String email;
  String? phone;
  String role;
  String? imageUrl;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.role = "user",
    this.imageUrl,
  });

  void updateProfile({String? newName, String? newPhone, String? newImageUrl}) {
    if (newName != null) name = newName;
    if (newPhone != null) phone = newPhone;
    if (newImageUrl != null) imageUrl = newImageUrl;
  }

  void changeRole(String newRole) {
    role = newRole;
  }

  bool get isAdmin => role == "admin";

  bool get isUser => role == "user";

  bool get isStylist => role == "stylist";
}
