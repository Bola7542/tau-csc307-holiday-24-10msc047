import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';
import '../widgets/contact_row.dart';
import '../widgets/fact_grid.dart';
import '../widgets/profile_banner.dart';
import '../widgets/theme_toggle.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.profile,
    required this.dark,
    required this.onThemeChanged,
  });

  final Profile profile;
  final bool dark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Digital ID'),
        actions: [
          ThemeToggle(dark: dark, onChanged: onThemeChanged),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                children: [
                  ProfileBanner(profile: profile),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FactGrid(
                          facts: {
                            'Matric no.': profile.matricNo,
                            'Department': profile.department,
                            'Level': '${profile.level} Level',
                          },
                        ),
                        const SizedBox(height: 28),
                        Text('Bio', style: text.titleLarge),
                        const SizedBox(height: 8),
                        Text(profile.bio, style: text.bodyLarge),
                        const SizedBox(height: 28),
                        Text('Contact', style: text.titleLarge),
                        const SizedBox(height: 4),
                        for (final contact in profile.contacts)
                          ContactRow(contact: contact),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
