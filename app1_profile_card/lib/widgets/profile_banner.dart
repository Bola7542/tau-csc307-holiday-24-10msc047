import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';

/// Coloured strip with the avatar overlapping its lower edge and the name
/// underneath.
class ProfileBanner extends StatelessWidget {
  const ProfileBanner({super.key, required this.profile});

  static const _stripHeight = 112.0;
  static const _avatarRadius = 52.0;

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: _stripHeight + _avatarRadius,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: _stripHeight,
                child: ColoredBox(color: colors.primary),
              ),
              // The outer circle matches the page, so it reads as a border.
              CircleAvatar(
                radius: _avatarRadius,
                backgroundColor: colors.surface,
                child: CircleAvatar(
                  radius: _avatarRadius - 5,
                  backgroundColor: colors.tertiaryContainer,
                  child: Text(
                    profile.initials,
                    textScaler: TextScaler.noScaling,
                    style: text.headlineLarge?.copyWith(
                      color: colors.onTertiaryContainer,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Text(
            profile.name,
            textAlign: TextAlign.center,
            style: text.headlineMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
