import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../theme/disha_theme.dart';

/// Opens a scrollable bottom sheet with entrance exams, timeline, and clickable
/// specialization breakdowns for a [CareerTrackCopy].
void showCareerTrackDetailSheet(
  BuildContext context, {
  required DishaStrings strings,
  required CareerTrackCopy track,
  CareerSpecializationCopy? initialSpecialization,
}) {
  final orderedSpecs = <CareerSpecializationCopy>[
    if (initialSpecialization != null) initialSpecialization,
    ...track.specializations.where((s) => s.name != initialSpecialization?.name),
  ];

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: DishaColors.cardLight,
    shape: RoundedRectangleBorder(borderRadius: DishaRadius.bottomSheetBorder),
    builder: (sheetContext) {
      final maxHeight = MediaQuery.sizeOf(sheetContext).height * 0.85;
      return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            DishaSpacing.screenPadding,
            DishaSpacing.md,
            DishaSpacing.screenPadding,
            MediaQuery.viewInsetsOf(sheetContext).bottom + DishaSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: DishaColors.borderLight,
                    borderRadius: DishaRadius.pillBorder,
                  ),
                ),
              ),
              const SizedBox(height: DishaSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: DishaColors.mint,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      track.emoji,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: DishaSpacing.sm),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        track.title,
                        style: DishaTypography.h2.copyWith(
                          color: DishaColors.textOnLight,
                        ),
                      ),
                    ),
                  ),
                  Semantics(
                    button: true,
                    label: MaterialLocalizations.of(sheetContext).closeButtonTooltip,
                    child: InkWell(
                      onTap: () => Navigator.of(sheetContext).pop(),
                      borderRadius: DishaRadius.pillBorder,
                      child: const SizedBox(
                        width: DishaSpacing.minTouchTarget,
                        height: DishaSpacing.minTouchTarget,
                        child: Icon(
                          Icons.close_rounded,
                          color: DishaColors.mutedOnLight,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: DishaSpacing.sm),
              Text(
                track.summary,
                style: DishaTypography.body.copyWith(
                  color: DishaColors.mutedOnLight,
                ),
              ),
              if (track.entranceInfo.isNotEmpty) ...[
                const SizedBox(height: DishaSpacing.md),
                _DetailInfoTile(
                  icon: Icons.assignment_turned_in_rounded,
                  label: strings.entranceLabel,
                  value: track.entranceInfo,
                  accentColor: DishaColors.growthGreen,
                  surfaceColor: DishaColors.mint.withAlpha(110),
                ),
              ],
              if (track.timeline.isNotEmpty) ...[
                const SizedBox(height: DishaSpacing.xs),
                _DetailInfoTile(
                  icon: Icons.schedule_rounded,
                  label: strings.timelineLabel,
                  value: track.timeline,
                  accentColor: DishaColors.deepForest,
                  surfaceColor: DishaColors.softPeach.withAlpha(110),
                ),
              ],
              if (orderedSpecs.isNotEmpty) ...[
                const SizedBox(height: DishaSpacing.lg),
                Text(
                  strings.exploreFieldsTitle,
                  style: DishaTypography.h2.copyWith(
                    color: DishaColors.textOnLight,
                  ),
                ),
                const SizedBox(height: DishaSpacing.sm),
                for (int i = 0; i < orderedSpecs.length; i++) ...[
                  _SpecializationDetailCard(
                    spec: orderedSpecs[i],
                    focusLabel: strings.focusLabel,
                    rolesLabel: strings.rolesLabel,
                    highlighted:
                        initialSpecialization != null && i == 0,
                  ),
                  if (i < orderedSpecs.length - 1)
                    const SizedBox(height: DishaSpacing.sm),
                ],
              ],
            ],
          ),
        ),
      );
    },
  );
}

class _DetailInfoTile extends StatelessWidget {
  const _DetailInfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.accentColor,
    required this.surfaceColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accentColor;
  final Color surfaceColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DishaSpacing.sm),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: DishaRadius.buttonBorder,
        border: Border.all(color: DishaColors.borderLight, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: accentColor),
          const SizedBox(width: DishaSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: DishaTypography.label.copyWith(
                    color: DishaColors.textOnLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: DishaTypography.body.copyWith(
                    fontSize: 16,
                    color: DishaColors.textOnLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecializationDetailCard extends StatelessWidget {
  const _SpecializationDetailCard({
    required this.spec,
    required this.focusLabel,
    required this.rolesLabel,
    required this.highlighted,
  });

  final CareerSpecializationCopy spec;
  final String focusLabel;
  final String rolesLabel;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: BoxDecoration(
        color: highlighted ? DishaColors.mint.withAlpha(90) : DishaColors.lightBackground,
        borderRadius: DishaRadius.cardBorder,
        border: Border.all(
          color: highlighted ? DishaColors.sunriseOrange : DishaColors.borderLight,
          width: highlighted ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            spec.name,
            style: DishaTypography.button.copyWith(
              color: DishaColors.textOnLight,
            ),
          ),
          const SizedBox(height: DishaSpacing.xs),
          Text(
            '$focusLabel: ${spec.focus}',
            style: DishaTypography.body.copyWith(
              fontSize: 16,
              color: DishaColors.textOnLight,
            ),
          ),
          const SizedBox(height: DishaSpacing.xxs),
          Text(
            '$rolesLabel: ${spec.roles}',
            style: DishaTypography.label.copyWith(
              color: DishaColors.deepForest,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Interactive wrap of career specialization pills (e.g. AI-DS, ML, ECE, MBBS).
class DishaSpecializationChips extends StatelessWidget {
  const DishaSpecializationChips({
    super.key,
    required this.strings,
    required this.track,
    this.onDarkSurface = false,
  });

  final DishaStrings strings;
  final CareerTrackCopy track;
  final bool onDarkSurface;

  @override
  Widget build(BuildContext context) {
    if (track.specializations.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: DishaSpacing.xs,
      runSpacing: DishaSpacing.xs,
      children: track.specializations.map((spec) {
        return Semantics(
          button: true,
          label: spec.name,
          child: Material(
            color: onDarkSurface ? DishaColors.deepForest : DishaColors.lightBackground,
            borderRadius: DishaRadius.pillBorder,
            child: InkWell(
              onTap: () => showCareerTrackDetailSheet(
                context,
                strings: strings,
                track: track,
                initialSpecialization: spec,
              ),
              borderRadius: DishaRadius.pillBorder,
              child: Container(
                constraints: const BoxConstraints(
                  minWidth: DishaSpacing.minTouchTarget,
                  minHeight: DishaSpacing.minTouchTarget,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: DishaSpacing.sm,
                  vertical: DishaSpacing.xs,
                ),
                decoration: BoxDecoration(
                  borderRadius: DishaRadius.pillBorder,
                  border: Border.all(
                    color: onDarkSurface
                        ? DishaColors.borderDark
                        : DishaColors.growthGreen.withAlpha(110),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        spec.name,
                        maxLines: 2,
                        softWrap: true,
                        style: DishaTypography.label.copyWith(
                          color: onDarkSurface
                              ? DishaColors.mint
                              : DishaColors.textOnLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12,
                      color: onDarkSurface
                          ? DishaColors.softPeach
                          : DishaColors.growthGreen,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Compact entrance exam and study timeline lines for a career track.
class DishaCareerMetaLines extends StatelessWidget {
  const DishaCareerMetaLines({
    super.key,
    required this.strings,
    required this.track,
    this.onDarkSurface = false,
  });

  final DishaStrings strings;
  final CareerTrackCopy track;
  final bool onDarkSurface;

  @override
  Widget build(BuildContext context) {
    final labelColor =
        onDarkSurface ? DishaColors.softPeach : DishaColors.deepForest;
    final valueColor =
        onDarkSurface ? DishaColors.mutedOnDark : DishaColors.textOnLight;
    final iconColor =
        onDarkSurface ? DishaColors.mint : DishaColors.growthGreen;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (track.entranceInfo.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.assignment_turned_in_rounded,
                  size: 18,
                  color: iconColor,
                ),
              ),
              const SizedBox(width: DishaSpacing.xs),
              Expanded(
                child: Text(
                  '${strings.entranceLabel}: ${track.entranceInfo}',
                  style: DishaTypography.label.copyWith(
                    color: valueColor,
                  ),
                ),
              ),
            ],
          ),
        if (track.entranceInfo.isNotEmpty && track.timeline.isNotEmpty)
          const SizedBox(height: DishaSpacing.xxs),
        if (track.timeline.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.schedule_rounded,
                  size: 18,
                  color: labelColor,
                ),
              ),
              const SizedBox(width: DishaSpacing.xs),
              Expanded(
                child: Text(
                  '${strings.timelineLabel}: ${track.timeline}',
                  style: DishaTypography.label.copyWith(
                    color: valueColor,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// Accessible pill button that opens [showCareerTrackDetailSheet].
class DishaCareerDetailsButton extends StatelessWidget {
  const DishaCareerDetailsButton({
    super.key,
    required this.strings,
    required this.track,
    this.onDarkSurface = false,
    this.semanticsPrefix,
  });

  final DishaStrings strings;
  final CareerTrackCopy track;
  final bool onDarkSurface;
  final String? semanticsPrefix;

  @override
  Widget build(BuildContext context) {
    final prefix = semanticsPrefix == null ? '' : '$semanticsPrefix ';
    return Semantics(
      button: true,
      label: '$prefix${strings.viewCareerDetailsLabel}',
      child: InkWell(
        onTap: () => showCareerTrackDetailSheet(
          context,
          strings: strings,
          track: track,
        ),
        borderRadius: DishaRadius.pillBorder,
        child: Container(
          constraints: const BoxConstraints(
            minWidth: DishaSpacing.minTouchTarget,
            minHeight: DishaSpacing.minTouchTarget,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: DishaSpacing.md,
            vertical: DishaSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: onDarkSurface
                ? DishaColors.deepForest
                : DishaColors.mint.withAlpha(125),
            borderRadius: DishaRadius.pillBorder,
            border: Border.all(
              color: onDarkSurface
                  ? DishaColors.borderDark
                  : DishaColors.growthGreen.withAlpha(90),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.menu_book_rounded,
                size: 18,
                color: onDarkSurface
                    ? DishaColors.softPeach
                    : DishaColors.deepForest,
              ),
              const SizedBox(width: DishaSpacing.xs),
              Flexible(
                child: Text(
                  strings.viewCareerDetailsLabel,
                  maxLines: 2,
                  softWrap: true,
                  style: DishaTypography.label.copyWith(
                    color: onDarkSurface
                        ? DishaColors.softPeach
                        : DishaColors.deepForest,
                    fontWeight: FontWeight.w600,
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

/// Interactive overview card showing career details and clickable specialization fields.
class DishaCareerOverviewCard extends StatelessWidget {
  const DishaCareerOverviewCard({
    super.key,
    required this.strings,
    required this.track,
  });

  final DishaStrings strings;
  final CareerTrackCopy track;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: DishaSurfaces.lightCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.exploreFieldsTitle,
            maxLines: 2,
            softWrap: true,
            style: DishaTypography.h2.copyWith(
              fontSize: 20,
              color: DishaColors.textOnLight,
            ),
          ),
          const SizedBox(height: DishaSpacing.xs),
          DishaCareerMetaLines(strings: strings, track: track),
          const SizedBox(height: DishaSpacing.sm),
          Text(
            strings.tapFieldHint,
            style: DishaTypography.label.copyWith(
              color: DishaColors.mutedOnLight,
            ),
          ),
          const SizedBox(height: DishaSpacing.xs),
          DishaSpecializationChips(strings: strings, track: track),
          const SizedBox(height: DishaSpacing.sm),
          DishaCareerDetailsButton(strings: strings, track: track),
        ],
      ),
    );
  }
}
