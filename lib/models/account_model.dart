class AccountModel {
  AccountModel({
    this.accountId,
    this.username,
    this.displayName,
  });

  int? accountId;
  String? username;
  String? displayName;

  factory AccountModel.fromJson(Map<String, dynamic> json) => AccountModel(
        accountId: json['accountId'],
        username: json['username'],
        displayName: json['displayName'],
      );

  Map<String, dynamic> toJson() => {
        'accountId': accountId,
        'username': username,
        'displayName': displayName,
      };
}
