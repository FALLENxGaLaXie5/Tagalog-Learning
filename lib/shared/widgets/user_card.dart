import 'package:flutter/material.dart';
import 'package:tagalog_learning/data/models/user_model.dart';

class UserCard extends StatelessWidget {
  final UserModel user;

  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple.shade100,
          child: Text(
            user.username.isNotEmpty
                ? user.username[0].toUpperCase()
                : '?',
          ),
        ),
        title: Text(user.username),
        subtitle: Text(user.email),
        trailing: Text(
          'XP: ${user.xp}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}