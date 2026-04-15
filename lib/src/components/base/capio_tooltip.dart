import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_shadows.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';

class CapioTooltip extends StatefulWidget {
  final Widget child;
  final String message;
  final Widget? richMessage;
  final Duration waitDuration;
  final Duration showDuration;
  final EdgeInsetsGeometry padding;
  final double verticalOffset;

  const CapioTooltip({
    super.key,
    required this.child,
    required this.message,
    this.richMessage,
    this.waitDuration = const Duration(milliseconds: 500),
    this.showDuration = const Duration(milliseconds: 1500),
    this.padding = const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    this.verticalOffset = 24.0,
  });

  @override
  State<CapioTooltip> createState() => _CapioTooltipState();
}

class _CapioTooltipState extends State<CapioTooltip> {
  // Using Flutter's Tooltip internally but completely overriding its decoration
  // since we can't use Material components like TooltipTheme directly.
  // Wait, Flutter's Tooltip widget comes from 'package:flutter/material.dart'
  // But we are ONLY allowed to use core widgets without Material.
  // Building a custom tooltip with OverlayEntry is more pure.

  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isHovered = false;

  void _showTooltip() {
    if (_overlayEntry != null) return;

    final theme = context.capioTheme;
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          width: null,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: Offset(0, size.height + widget.verticalOffset - 16),
            child: Align(
              alignment: Alignment.topCenter,
              child: AnimatedOpacity(
                opacity: _isHovered ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 150),
                child: Container(
                  padding: widget.padding,
                  decoration: BoxDecoration(
                    color: theme.foreground,
                    borderRadius: CapioBorderRadius.sm,
                    boxShadow: CapioShadows.sm,
                  ),
                  child:
                      widget.richMessage ??
                      Text(
                        widget.message,
                        style: CapioTypography.labelSmall.copyWith(
                          color: theme.background,
                        ),
                      ),
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideTooltip() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _hideTooltip();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: MouseRegion(
        onEnter: (event) {
          setState(() {
            _isHovered = true;
          });
          Future.delayed(widget.waitDuration, () {
            if (_isHovered && mounted) {
              _showTooltip();
            }
          });
        },
        onExit: (event) {
          setState(() {
            _isHovered = false;
          });
          _hideTooltip();
        },
        child: GestureDetector(
          onLongPress: () {
            setState(() {
              _isHovered = true;
            });
            if (mounted) {
              _showTooltip();
            }
            Future.delayed(widget.showDuration, () {
              if (mounted) {
                setState(() {
                  _isHovered = false;
                });
                _hideTooltip();
              }
            });
          },
          child: widget.child,
        ),
      ),
    );
  }
}
