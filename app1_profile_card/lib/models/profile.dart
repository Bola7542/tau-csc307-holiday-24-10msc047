import 'package:material_ui/material_ui.dart';

/// One way to reach the student, shown as a row on the profile.
class Contact {
  const Contact(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;
}

/// Everything the profile page displays.
class Profile {
  const Profile({
    required this.name,
    required this.matricNo,
    required this.department,
    required this.level,
    required this.bio,
    required this.contacts,
  });

  final String name;
  final String matricNo;
  final String department;
  final int level;
  final String bio;
  final List<Contact> contacts;

  /// First letters of the first two names, used inside the avatar.
  String get initials => name
      .split(' ')
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => word[0].toUpperCase())
      .join();
}
