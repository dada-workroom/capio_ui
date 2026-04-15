import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/widgets.dart';

class CapioPageableBottomSheet extends StatefulWidget {
  final Object currentPageKey;
  final Widget child;
  final EdgeInsets? padding;
  final bool showShell;
  final Widget? topFloatingWidget;

  const CapioPageableBottomSheet({
    super.key,
    required this.currentPageKey,
    required this.child,
    this.padding,
    this.showShell = true,
    this.topFloatingWidget,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required Object currentPageKey,
    required Widget child,
    EdgeInsets? padding,
    Widget? topFloatingWidget,
  }) {
    CapioFeedback.selection();
    return Navigator.push<T>(
      context,
      _CapioBottomSheetRoute<T>(
        builder: (context) => CapioPageableBottomSheet(
          currentPageKey: currentPageKey,
          padding: padding,
          showShell: true,
          topFloatingWidget: topFloatingWidget,
          child: child,
        ),
      ),
    );
  }

  @override
  State<CapioPageableBottomSheet> createState() =>
      _CapioPageableBottomSheetState();
}

class _CapioPageableBottomSheetState extends State<CapioPageableBottomSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _dragController;
  double _dragOffset = 0;

  @override
  void initState() {
    super.initState();
    _dragController =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 300),
        )..addListener(() {
          setState(() {
            _dragOffset = _dragController.value;
          });
        });
  }

  @override
  void didUpdateWidget(CapioPageableBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentPageKey != oldWidget.currentPageKey) {
      CapioFeedback.selection();
    }
  }

  @override
  void dispose() {
    _dragController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final isDesktop = MediaQuery.of(context).size.width > 600;

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.showShell)
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              color: theme.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        Flexible(
          child: AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              layoutBuilder:
                  (Widget? currentChild, List<Widget> previousChildren) {
                    return Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        ...previousChildren.map(
                          (child) => Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: child,
                          ),
                        ),
                        ?currentChild,
                      ],
                    );
                  },
              switchInCurve: Curves.easeInOutCubic,
              switchOutCurve: Curves.easeInOutCubic,
              transitionBuilder: (child, animation) {
                final offsetAnimation =
                    Tween<Offset>(
                      begin: const Offset(0.12, 0),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutCubic,
                        reverseCurve: Curves.easeInCubic,
                      ),
                    );
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  ),
                );
              },
              child: widget.child,
            ),
          ),
        ),
      ],
    );

    if (!widget.showShell) {
      return content;
    }

    return GestureDetector(
      onVerticalDragUpdate: (details) {
        setState(() {
          _dragOffset += details.delta.dy;
          if (_dragOffset < 0) _dragOffset = 0;
          _dragController.value = _dragOffset;
        });
      },
      onVerticalDragEnd: (details) {
        if (_dragOffset > 100 || details.primaryVelocity! > 300) {
          Navigator.pop(context);
        } else {
          _dragController.animateTo(
            0,
            curve: Curves.easeOutBack,
            duration: const Duration(milliseconds: 400),
          );
        }
      },
      child: Transform.translate(
        offset: Offset(0, _dragOffset),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.topFloatingWidget != null) widget.topFloatingWidget!,
              Container(
                decoration: BoxDecoration(
                  color: theme.background,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                constraints: BoxConstraints(
                  minHeight: 280,
                  maxHeight: MediaQuery.of(context).size.height * 0.9,
                  maxWidth: isDesktop ? 480 : double.infinity,
                ),
                padding:
                    widget.padding ??
                    EdgeInsets.only(
                      top: 8,
                      left: 24,
                      right: 24,
                      bottom:
                          MediaQuery.of(context).padding.bottom +
                          MediaQuery.of(context).viewInsets.bottom +
                          20,
                    ),
                child: content,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CapioBottomSheetRoute<T> extends PopupRoute<T> {
  final WidgetBuilder builder;

  _CapioBottomSheetRoute({required this.builder});

  @override
  Color? get barrierColor => const Color(0x66000000);

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Close';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 400);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return Builder(builder: builder);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final isDesktop = MediaQuery.of(context).size.width > 600;
    final sheetOffset = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: animation, curve: Curves.fastOutSlowIn));

    return Align(
      alignment: Alignment.bottomCenter,
      child: SlideTransition(
        position: sheetOffset,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isDesktop ? 480 : double.infinity,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class CapioBottomSheetHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;
  final Widget? backIcon;

  const CapioBottomSheetHeader({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
    this.backIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          if (onBack != null)
            CapioInteractive(
              onTap: onBack,
              child: Container(
                padding: const EdgeInsets.all(4),
                child:
                    backIcon ?? const Text("←", style: TextStyle(fontSize: 24)),
              ),
            ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: typography.sectionTitle.copyWith(color: theme.foreground),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class CapioBottomSheetActionItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final String? subtitle;
  final String? value;
  final VoidCallback? onTap;
  final Color? labelColor;
  final Color? iconColor;

  const CapioBottomSheetActionItem({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    this.value,
    this.onTap,
    this.labelColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;
    final hasSubtitle = subtitle != null;

    return CapioInteractive(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: onTap == null ? 0.4 : 1.0,
        child: Container(
          constraints: BoxConstraints(minHeight: hasSubtitle ? 64 : 56),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              icon,
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      style: typography.body.copyWith(
                        color: labelColor ?? theme.foreground,
                      ),
                    ),
                    if (hasSubtitle)
                      Text(
                        subtitle!,
                        style: typography.bodySmall.copyWith(
                          color: theme.mutedForeground,
                        ),
                      ),
                  ],
                ),
              ),
              if (value != null)
                Text(
                  value!,
                  style: typography.bodySmall.copyWith(
                    color: theme.mutedForeground,
                  ),
                ),
              if (onTap != null && value == null)
                const Opacity(opacity: 0.5, child: Text("→")),
            ],
          ),
        ),
      ),
    );
  }
}

class CapioBottomSheetSwitchItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool enabled;

  const CapioBottomSheetSwitchItem({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final typography = context.capioTypography;
    final hasSubtitle = subtitle != null;
    final isActuallyEnabled = enabled && onChanged != null;

    return CapioInteractive(
      onTap: isActuallyEnabled ? () => onChanged?.call(!value) : null,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: isActuallyEnabled ? 1.0 : 0.4,
        child: Container(
          constraints: BoxConstraints(minHeight: hasSubtitle ? 64 : 56),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              icon,
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      style: typography.body.copyWith(color: theme.foreground),
                    ),
                    if (hasSubtitle)
                      Text(
                        subtitle!,
                        style: typography.bodySmall.copyWith(
                          color: theme.mutedForeground,
                        ),
                      ),
                  ],
                ),
              ),
              // Custom Switch
              Container(
                width: 44,
                height: 24,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: value ? theme.foreground : theme.muted,
                  border: Border.all(color: theme.border),
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 150),
                  alignment: value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.background,
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CapioBottomSheetDivider extends StatelessWidget {
  const CapioBottomSheetDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: theme.border.withValues(alpha: 0.5),
    );
  }
}
