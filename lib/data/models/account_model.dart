class AccountModel {
  AccountModel({
    this.accountId,
    this.username,
    this.displayName,
    this.avatarUrl,
    this.biography,
  });

  String? accountId;
  String? username;
  String? displayName;
  String? avatarUrl;
  String? biography;

  factory AccountModel.fromJson(Map<String, dynamic> json) => AccountModel(
        accountId: json['accountId'],
        username: json['username'],
        displayName: json['displayName'],
        avatarUrl: json['avatarUrl'],
        biography: json['biography'],
      );

  Map<String, dynamic> toJson() => {
        'accountId': accountId,
        'username': username,
        'displayName': displayName,
        'avatarUrl': avatarUrl,
        'biography': biography,
      };
}
