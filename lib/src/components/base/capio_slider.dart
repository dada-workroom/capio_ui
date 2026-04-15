import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_colors.dart';
import 'capio_interactive.dart';

class CapioSlider extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const CapioSlider({
    super.key,
    required this.value,
    this.min = 0.0,
    this.max = 1.0,
    required this.onChanged,
  });

  @override
  State<CapioSlider> createState() => _CapioSliderState();
}

class _CapioSliderState extends State<CapioSlider> {
  void _handleDrag(DragUpdateDetails details, double width) {
    if (width <= 0) return;
    final double percent = (details.localPosition.dx / width).clamp(0.0, 1.0);
    final double newValue = widget.min + (widget.max - widget.min) * percent;
    widget.onChanged(newValue);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final double percent =
        ((widget.value - widget.min) / (widget.max - widget.min)).clamp(
          0.0,
          1.0,
        );

    return LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = constraints.maxWidth;
        return GestureDetector(
          onHorizontalDragUpdate: (details) => _handleDrag(details, trackWidth),
          onTapDown: (details) {
            final double p = (details.localPosition.dx / trackWidth).clamp(
              0.0,
              1.0,
            );
            widget.onChanged(widget.min + (widget.max - widget.min) * p);
          },
          child: CapioInteractive(
            onTap: () {},
            child: Container(
              height: 24,
              color: CapioColors.transparent, // Transparent target area
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  // Track background
                  Container(
                    height: 4,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: theme.muted,
                      borderRadius: CapioBorderRadius.full,
                    ),
                  ),
                  // Active track
                  Container(
                    height: 4,
                    width: trackWidth * percent,
                    decoration: BoxDecoration(
                      color: theme.primary,
                      borderRadius: CapioBorderRadius.full,
                    ),
                  ),
                  // Thumb
                  Positioned(
                    left: (trackWidth * percent) - 10,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: theme.background,
                        shape: BoxShape.circle,
                        border: Border.all(color: theme.primary, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
