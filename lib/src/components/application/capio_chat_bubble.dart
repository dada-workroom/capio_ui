import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';

class CapioChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final String? timestamp;
  final Widget? avatar;

  const CapioChatBubble({
    super.key,
    required this.message,
    this.isMe = false,
    this.timestamp,
    this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    final bgColor = isMe ? theme.primary : theme.muted;
    final fgColor = isMe ? theme.primaryForeground : theme.foreground;
    final borderRadius = BorderRadius.only(
      topLeft: const Radius.circular(16),
      topRight: const Radius.circular(16),
      bottomLeft: isMe ? const Radius.circular(16) : const Radius.circular(4),
      bottomRight: isMe ? const Radius.circular(4) : const Radius.circular(16),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && avatar != null) ...[avatar!, const SizedBox(width: 8)],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: borderRadius,
                  ),
                  child: Text(
                    message,
                    style: CapioTypography.body.copyWith(color: fgColor),
                  ),
                ),
                if (timestamp != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    timestamp!,
                    style: CapioTypography.labelSmall.copyWith(
                      color: theme.mutedForeground,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (isMe && avatar != null) ...[const SizedBox(width: 8), avatar!],
        ],
      ),
    );
  }
}
