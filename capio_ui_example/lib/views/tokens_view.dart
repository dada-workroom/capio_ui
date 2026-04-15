import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/widgets.dart';

class TokensView extends StatelessWidget {
  const TokensView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Design Tokens', style: CapioTypography.h2),
        const SizedBox(height: 8),
        Text(
          'The foundation of the Capio UI Design System.',
          style: CapioTypography.body.copyWith(color: theme.mutedForeground),
        ),
        const SizedBox(height: 32),
        _ColorSection(
          title: 'Brand Colors',
          colors: {
            'Primary': theme.primary,
            'Primary Foreground': theme.primaryForeground,
          },
        ),
        const SizedBox(height: 24),
        _ColorSection(
          title: 'Backgrounds & Surfaces',
          colors: {
            'Background': theme.background,
            'Foreground': theme.foreground,
            'Muted': theme.muted,
            'Muted Foreground': theme.mutedForeground,
          },
        ),
        const SizedBox(height: 24),
        _ColorSection(
          title: 'Borders & Interaction',
          colors: {
            'Border': theme.border,
            'Destructive': theme.destructive,
            'Destructive Foreground': theme.destructiveForeground,
          },
        ),
        const SizedBox(height: 32),
        Text('Typography', style: CapioTypography.h3),
        const SizedBox(height: 16),
        _TypographyRow(label: 'H1', style: CapioTypography.h1),
        _TypographyRow(label: 'H2', style: CapioTypography.h2),
        _TypographyRow(label: 'H3', style: CapioTypography.h3),
        _TypographyRow(label: 'H4', style: CapioTypography.h4),
        _TypographyRow(label: 'Body', style: CapioTypography.body),
        _TypographyRow(
          label: 'Body Small',
          style: CapioTypography.bodySmall,
        ),
        _TypographyRow(
          label: 'Label Large',
          style: CapioTypography.labelLarge,
        ),
        _TypographyRow(
          label: 'Label Small',
          style: CapioTypography.labelSmall,
        ),
      ],
    );
  }
}

class _ColorSection extends StatelessWidget {
  final String title;
  final Map<String, Color> colors;

  const _ColorSection({required this.title, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: CapioTypography.h4),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: colors.entries
              .map((e) => _ColorChip(name: e.key, color: e.value))
              .toList(),
        ),
      ],
    );
  }
}

class _ColorChip extends StatelessWidget {
  final String name;
  final Color color;

  const _ColorChip({required this.name, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: CapioBorderRadius.md,
            border: Border.all(color: theme.border),
            boxShadow: CapioShadows.sm,
          ),
        ),
        const SizedBox(height: 8),
        Text(name, style: CapioTypography.labelSmall),
      ],
    );
  }
}

class _TypographyRow extends StatelessWidget {
  final String label;
  final TextStyle style;

  const _TypographyRow({required this.label, required this.style});

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: CapioTypography.labelSmall.copyWith(
              color: theme.mutedForeground,
            ),
          ),
          const SizedBox(height: 4),
          Text('The quick brown fox jumps over the lazy dog.', style: style),
        ],
      ),
    );
  }
}
