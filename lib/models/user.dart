class UserModel {
  final String name;
  final String email;
  final String photoUrl;

  UserModel({
    required this.name,
    required this.email,
    required this.photoUrl,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'photoUrl': photoUrl,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        photoUrl: json['photoUrl'] ?? '',
      );
}
