import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/widgets.dart';

import '../../theme/capio_theme.dart';

class CapioShrinkingHeader extends SliverPersistentHeaderDelegate {
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final double topPadding;
  final bool showBlur;

  CapioShrinkingHeader({
    required this.title,
    this.subtitle,
    this.trailing,
    this.topPadding = 0,
    this.showBlur = true,
  });

  @override
  double get maxExtent => 110.0 + topPadding;

  @override
  double get minExtent => 60.0 + topPadding;

  @override
  bool shouldRebuild(covariant CapioShrinkingHeader oldDelegate) {
    return oldDelegate.title != title ||
        oldDelegate.subtitle != subtitle ||
        oldDelegate.trailing != trailing ||
        oldDelegate.topPadding != topPadding ||
        oldDelegate.showBlur != showBlur;
  }

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final theme = context.capioTheme;
    final progress = math.min(1.0, shrinkOffset / (maxExtent - minExtent));

    // Interpolation for layout
    final headerVerticalPadding = 18.0 - (progress * 12.0); // 18 -> 6
    final subtitleOpacity = math.max(0.0, 1.0 - progress * 2.5);
    final subtitleTranslation = -10.0 * progress;

    final currentHeight = math.max(minExtent, maxExtent - shrinkOffset);

    return SizedBox(
      height: currentHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Progressive Blur Background
          if (showBlur && progress > 0)
            Opacity(
              opacity: math.min(1.0, progress * 1.5),
              child: ClipRect(
                child: ShaderMask(
                  shaderCallback: (bounds) {
                    return const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xFFFFFFFF),
                        Color(0x00FFFFFF),
                      ],
                      stops: [0.0, 0.6, 1.0],
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.dstIn,
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
                    child: Container(
                      color: theme.background.withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ),
            ),

          // Content
          Padding(
            padding: EdgeInsets.only(
              top: topPadding + headerVerticalPadding,
              bottom: headerVerticalPadding,
              left: 24,
              right: 24,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (subtitle != null && subtitleOpacity > 0.01)
                        Transform.translate(
                          offset: Offset(0, subtitleTranslation),
                          child: Opacity(
                            opacity: subtitleOpacity,
                            child: subtitle!,
                          ),
                        ),
                      title,
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
