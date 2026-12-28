import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';

/// The details on the card. Change them here and the whole app updates.
const myProfile = Profile(
  name: 'Gblolahan Bode Daniel',
  matricNo: '24/10MSC047',
  department: 'Computer Science',
  level: 300,
  bio:
      'I am a Computer Science student who likes finding out how things work '
      'and then building my own version. Right now I am learning Flutter.',
  contacts: [
    Contact(Icons.mail_outline, 'Email', 'EMAIL_TO_ADD'),
    Contact(Icons.call_outlined, 'Phone', 'PHONE_TO_ADD'),
    Contact(Icons.terminal, 'GitHub', 'Bola7542'),
  ],
);
