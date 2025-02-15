class UserModel {
  UserModel({
    this.email,
    this.dateOfBirth,
    this.bio,
  });

  String? email;
  String? dateOfBirth;
  String? bio;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        email: json['email'],
        dateOfBirth: json['date_of_birth'],
        bio: json['bio'],
      );

  Map<String, dynamic> toJson() => {
        'email': email,
        'date_of_birth': dateOfBirth,
        'bio': bio,
      };
}
