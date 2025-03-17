class UserModel {
  UserModel({
    this.uid,
    this.email,
    this.dateOfBirth,
  });

  final String? uid;
  final String? email;
  final String? dateOfBirth;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        uid: json['uid'],
        email: json['email'],
        dateOfBirth: json['date_of_birth'],
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'email': email,
        'date_of_birth': dateOfBirth,
      };
}
