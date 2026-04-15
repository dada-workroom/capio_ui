import 'package:capio_ui/capio_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

class BaseComponentsView extends StatefulWidget {
  const BaseComponentsView({super.key});

  @override
  State<BaseComponentsView> createState() => _BaseComponentsViewState();
}

class _BaseComponentsViewState extends State<BaseComponentsView> {
  bool _toggleVal = false;
  bool _checkVal = true;
  double _sliderVal = 0.5;

  @override
  Widget build(BuildContext context) {
    final theme = context.capioTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Base Components', style: CapioTypography.h2),
        const SizedBox(height: 8),
        Text(
          'Foundational standalone elements.',
          style: CapioTypography.body.copyWith(color: theme.mutedForeground),
        ),
        const SizedBox(height: 32),

        // Buttons
        _SectionTitle('CapioButton'),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            CapioButton(text: 'Primary', onPressed: () {}),
            CapioButton(
              text: 'Secondary',
              variant: CapioButtonVariant.secondary,
              onPressed: () {},
            ),
            CapioButton(
              text: 'Outline',
              variant: CapioButtonVariant.outline,
              onPressed: () {},
            ),
            CapioButton(
              text: 'Destructive',
              variant: CapioButtonVariant.destructive,
              onPressed: () {},
            ),
            CapioButton(
              text: 'Ghost',
              variant: CapioButtonVariant.ghost,
              onPressed: () {},
            ),
            CapioButton(text: 'Loading...', isLoading: true, onPressed: () {}),
          ],
        ),
        const SizedBox(height: 32),

        // Button Groups
        _SectionTitle('CapioButtonGroup'),
        CapioButtonGroup(
          buttons: [
            CapioButton(text: 'Day', onPressed: () {}),
            CapioButton(
              text: 'Week',
              variant: CapioButtonVariant.secondary,
              onPressed: () {},
            ),
            CapioButton(
              text: 'Month',
              variant: CapioButtonVariant.secondary,
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Inputs
        _SectionTitle('CapioInput'),
        const CapioInput(
          placeholder: 'Placeholder text...',
          obscureText: false,
        ),
        const SizedBox(height: 32),

        // Toggles and Checkboxes
        _SectionTitle('Forms Controls (CapioToggle, CapioCheckbox)'),
        Row(
          children: [
            CapioToggle(
              value: _toggleVal,
              onChanged: (v) => setState(() => _toggleVal = v),
            ),
            const SizedBox(width: 24),
            CapioCheckbox(
              value: _checkVal,
              onChanged: (v) => setState(() => _checkVal = v),
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Sliders
        _SectionTitle('CapioSlider'),
        CapioSlider(
          value: _sliderVal,
          onChanged: (v) => setState(() => _sliderVal = v),
        ),
        const SizedBox(height: 32),

        // Avatars
        _SectionTitle('CapioAvatar & CapioAvatarGroup'),
        Row(
          children: [
            const CapioAvatar(initials: 'AB'),
            const SizedBox(width: 12),
            const CapioAvatar(initials: 'CD'),
            const SizedBox(width: 24),
            CapioAvatarGroup(
              avatars: const [
                CapioAvatar(initials: 'X'),
                CapioAvatar(initials: 'Y'),
                CapioAvatar(initials: 'Z'),
                CapioAvatar(initials: 'W'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Badges and Tags
        _SectionTitle('CapioBadge & CapioTag'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            const CapioBadge(child: Text('Default')),
            const CapioBadge(
              variant: CapioBadgeVariant.secondary,
              child: Text('Secondary'),
            ),
            const CapioBadge(
              variant: CapioBadgeVariant.outline,
              child: Text('Outline'),
            ),
            const CapioBadge(
              variant: CapioBadgeVariant.destructive,
              child: Text('Destructive'),
            ),
            CapioTag(label: 'Design', onRemove: () {}),
            CapioTag(label: 'Flutter', onRemove: () {}),
          ],
        ),
        const SizedBox(height: 32),

        // Loading & Progress
        _SectionTitle('Loading / Progress'),
        Row(
          children: const [
            CapioLoadingIndicator(),
            SizedBox(width: 24),
            Expanded(child: CapioProgress(value: 0.65)),
          ],
        ),
        const SizedBox(height: 32),

        // Tooltip
        _SectionTitle('CapioTooltip'),
        CapioTooltip(
          message: 'This is a helpful hint!',
          child: CapioFeaturedIcon(icon: const Text('ℹ️')),
        ),
        const SizedBox(height: 32),

        // Featured Icon
        _SectionTitle('CapioFeaturedIcon'),
        Row(
          children: [
            CapioFeaturedIcon(
              icon: HugeIcon(icon: HugeIcons.strokeRoundedHeartAdd),
              variant: CapioFeaturedIconVariant.primary,
            ),
            SizedBox(width: 12),
            CapioFeaturedIcon(
              icon: HugeIcon(icon: HugeIcons.strokeRoundedAlert01),
              variant: CapioFeaturedIconVariant.destructive,
            ),
          ],
        ),
        const SizedBox(height: 80), // bottom padding
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: CapioTypography.h4.copyWith(
          color: context.capioTheme.foreground,
        ),
      ),
    );
  }
}
