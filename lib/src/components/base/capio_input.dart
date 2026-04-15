import 'package:flutter/widgets.dart';

import '../../theme/capio_radius.dart';
import '../../theme/capio_theme.dart';
import '../../theme/capio_typography.dart';

class CapioInput extends StatefulWidget {
  final String? placeholder;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? prefix;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;
  final String? errorText;

  const CapioInput({
    super.key,
    this.placeholder,
    this.controller,
    this.obscureText = false,
    this.prefix,
    this.suffix,
    this.onChanged,
    this.errorText,
  });

  @override
  State<CapioInput> createState() => _CapioInputState();
}

class _CapioInputState extends State<CapioInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  String _text = '';
  late final TextEditingController _effectiveController;

  @override
  void initState() {
    super.initState();
    _effectiveController = widget.controller ?? TextEditingController();
    _effectiveController.addListener(_handleTextChange);
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleTextChange() {
    if (_text != _effectiveController.text) {
      setState(() {
        _text = _effectiveController.text;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _effectiveController.removeListener(_handleTextChange);
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    final bool hasError = widget.errorText != null;

    final Color borderColor = hasError
        ? theme.destructive
        : _isFocused
        ? theme.primary
        : theme.input;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 44.0,
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          decoration: BoxDecoration(
            color: theme.background,
            border: Border.all(
              color: borderColor,
              width: _isFocused || hasError ? 2.0 : 1.0,
            ),
            borderRadius: CapioBorderRadius.md,
          ),
          child: Row(
            children: [
              if (widget.prefix != null) ...[
                widget.prefix!,
                const SizedBox(width: 8.0),
              ],
              Expanded(
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    if (_text.isEmpty && widget.placeholder != null)
                      Text(
                        widget.placeholder!,
                        style: CapioTypography.body.copyWith(
                          color: theme.mutedForeground,
                        ),
                      ),
                    EditableText(
                      controller: _effectiveController,
                      focusNode: _focusNode,
                      style: CapioTypography.body.copyWith(
                        color: theme.foreground,
                      ),
                      cursorColor: theme.primary,
                      backgroundCursorColor: theme.muted,
                      obscureText: widget.obscureText,
                      onChanged: widget.onChanged,
                    ),
                  ],
                ),
              ),
              if (widget.suffix != null) ...[
                const SizedBox(width: 8.0),
                widget.suffix!,
              ],
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 4.0),
          Text(
            widget.errorText!,
            style: CapioTypography.labelSmall.copyWith(
              color: theme.destructive,
            ),
          ),
        ],
      ],
    );
  }
}
