class UserModel
{
  final String id;
  final String username;
  final String email;
  final int xp;
  final DateTime? lastActiveDate;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.xp = 0,
    this.lastActiveDate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json)
  {
    return UserModel(
      id: json['id'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      xp: json['xp'] ?? 0,
      lastActiveDate: json['last_active_date'] != null
          ? DateTime.parse(json['last_active_date'])
          : null,
    );
  }

  Map<String, dynamic> toJson()
  {
    return {
      'id': id,
      'username': username,
      'email': email,
      'xp': xp,
      'last_active_date': lastActiveDate?.toIso8601String(),
    };
  }
}