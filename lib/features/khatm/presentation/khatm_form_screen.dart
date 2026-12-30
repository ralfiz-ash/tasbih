import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/localization/number_format.dart';
import '../../../core/localization/quantity_format.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/time/local_date.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/storage_action.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../quran/quran_providers.dart';
import '../domain/khatm_overview.dart';
import '../domain/khatm_plan.dart';
import '../domain/manage_khatm_journeys.dart';
import '../khatm_providers.dart';

/// Starts a journey, or edits the one with [journeyId].
class KhatmFormScreen extends ConsumerWidget {
  const KhatmFormScreen({this.journeyId, super.key});

  final int? journeyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final content = ref.watch(quranContentProvider);
    final id = journeyId;
    final existing = id == null
        ? const AsyncData<KhatmOverview?>(null)
        : ref.watch(khatmOverviewProvider(id));

    return SubPage(
      title: id == null ? l10n.khatmNew : l10n.khatmEdit,
      body: switch ((content, existing)) {
        (AsyncValue(value: final content?), AsyncValue(hasValue: true)) =>
          id != null && existing.value == null
              ? Center(child: Text(l10n.pageNotFound))
              : _Form(existing: existing.value, totalPages: content.pageCount),
        (AsyncValue(hasError: true), _) ||
        (_, AsyncValue(hasError: true)) => LoadError(
          onRetry: () => ref
            ..invalidate(quranContentProvider)
            ..invalidate(khatmJourneysProvider)
            ..invalidate(khatmReadingsProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.existing, required this.totalPages});

  final KhatmOverview? existing;
  final int totalPages;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  /// A juz a day, as in Ramadan.
  static const _defaultDays = 30;

  late final LocalDate _today = ref.read(currentDateProvider);
  late LocalDate _start = widget.existing?.journey.startDate ?? _today;
  late LocalDate _target =
      widget.existing?.journey.targetDate ?? _today.addDays(_defaultDays - 1);
  TextEditingController? _title;
  KhatmJourneyIssue? _saveIssue;
  bool _saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _title ??= TextEditingController(
      text:
          widget.existing?.journey.title ??
          AppLocalizations.of(context).khatmDefaultTitle,
    );
  }

  @override
  void dispose() {
    _title?.dispose();
    super.dispose();
  }

  Future<LocalDate?> _pick(LocalDate current) async {
    // Any plausible date can be chosen; the form explains a wrong combination.
    DateTime day(int offset) => _today.addDays(offset).startOfDay;
    final value = current.startOfDay;
    final (first, last) = (day(-365), day(3650));
    final picked = await showDatePicker(
      context: context,
      initialDate: value,
      firstDate: value.isBefore(first) ? value : first,
      lastDate: value.isAfter(last) ? value : last,
    );
    return picked == null ? null : LocalDate.fromDateTime(picked);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final manage = ref.read(manageKhatmJourneysProvider);
    final existing = widget.existing;
    KhatmJourneyIssue? issue;
    final saved = await tryToSave(context, () async {
      issue = existing == null
          ? await manage.start(
              title: _title!.text,
              startDate: _start,
              targetDate: _target,
              today: ref.read(currentDateProvider),
            )
          : await manage.edit(
              existing.journey,
              title: _title!.text,
              startDate: _start,
              targetDate: _target,
              today: ref.read(currentDateProvider),
            );
    });
    if (!mounted) return;
    if (saved && issue == null) {
      leavePage(context);
    } else {
      setState(() {
        _saving = false;
        _saveIssue = issue;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final issue =
        ManageKhatmJourneys.validate(
          title: _title!.text,
          startDate: _start,
          targetDate: _target,
          today: ref.watch(currentDateProvider),
        ) ??
        _saveIssue;
    final titleWrong =
        issue == KhatmJourneyIssue.titleMissing ||
        issue == KhatmJourneyIssue.titleTooLong;
    final problem = switch (issue) {
      KhatmJourneyIssue.targetBeforeStart => l10n.khatmErrorOrder,
      KhatmJourneyIssue.targetInPast => l10n.khatmErrorPast,
      KhatmJourneyIssue.anotherActive => l10n.khatmErrorActive,
      _ => null,
    };

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.maxContentWidth,
        ),
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          children: [
            TextField(
              controller: _title,
              onChanged: (_) => setState(() {}),
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.khatmName,
                errorText: titleWrong
                    ? l10n.khatmErrorTitle(
                        formatCount(
                          context,
                          ManageKhatmJourneys.maxTitleLength,
                        ),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceM),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _DateTile(
                    icon: Icons.play_circle_outline,
                    label: l10n.khatmStartDate,
                    date: _start,
                    onTap: () async {
                      final date = await _pick(_start);
                      if (date != null && mounted) {
                        setState(() => _start = date);
                      }
                    },
                  ),
                  _DateTile(
                    icon: Icons.flag_outlined,
                    label: l10n.khatmTargetDate,
                    date: _target,
                    onTap: () async {
                      final date = await _pick(_target);
                      if (date != null && mounted) {
                        setState(() => _target = date);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceM),
            if (problem != null)
              Text(
                problem,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              )
            else if (!(_target < _start))
              _Requirement(
                pages:
                    widget.existing?.plan.pagesLeft ??
                    widget.totalPages.toDouble(),
                days: daysInclusive(_start < _today ? _today : _start, _target),
              ),
            const SizedBox(height: AppDimensions.spaceL),
            FilledButton(
              onPressed:
                  _saving ||
                      (issue != null &&
                          issue != KhatmJourneyIssue.anotherActive)
                  ? null
                  : _save,
              child: Text(
                widget.existing == null ? l10n.khatmStart : l10n.save,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.icon,
    required this.label,
    required this.date,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final LocalDate date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(label),
    subtitle: Text(formatDate(context, date)),
    trailing: const Icon(Icons.edit_calendar_outlined),
    onTap: onTap,
  );
}

/// What the chosen dates mean for each day.
class _Requirement extends StatelessWidget {
  const _Requirement({required this.pages, required this.days});

  final double pages;
  final int days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceM),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Column(
        children: [
          Text(
            l10n.khatmPerDay(
              formatPages(context, pagesPerDay(pages, max(1, days)).toDouble()),
            ),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.khatmPerDayFor(
              formatDays(context, days),
              formatPages(context, pages),
            ),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
