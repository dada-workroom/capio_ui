import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import 'capio_avatar.dart';

class CapioAvatarGroup extends StatelessWidget {
  final List<CapioAvatar> avatars;
  final int maxAvatars;
  final double overlap;

  const CapioAvatarGroup({
    super.key,
    required this.avatars,
    this.maxAvatars = 4,
    this.overlap = 0.4,
  });

  @override
  Widget build(BuildContext context) {
    if (avatars.isEmpty) return const SizedBox.shrink();

    final theme = context.capioTheme;
    final int displayCount = avatars.length > maxAvatars
        ? maxAvatars
        : avatars.length;
    final int remainingCount = avatars.length - displayCount;
    final double avatarSize = avatars.first.size;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < displayCount; i++)
          Align(
            widthFactor: i == displayCount - 1 && remainingCount == 0
                ? 1.0
                : (1.0 - overlap),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: theme.background, width: 2.0),
              ),
              child: avatars[i],
            ),
          ),
        if (remainingCount > 0)
          Align(
            widthFactor: 1.0,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: theme.background, width: 2.0),
              ),
              child: CapioAvatar(
                initials: '+$remainingCount',
                size: avatarSize,
                backgroundColor: theme.secondary,
              ),
            ),
          ),
      ],
    );
  }
}
