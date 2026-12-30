import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/quantity_format.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/widgets/ayah_picker.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/storage_action.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../quran/ayah_label.dart';
import '../../quran/domain/ayah_ref.dart';
import '../../quran/domain/quran_content.dart';
import '../../quran/quran_providers.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_overview.dart';
import '../domain/khatm_plan.dart';
import '../domain/record_khatm_reading.dart';
import '../khatm_providers.dart';

/// Shows what would be recorded and records it only after the user confirms.
class RecordReadingScreen extends ConsumerWidget {
  const RecordReadingScreen({required this.journeyId, this.upTo, super.key});

  final int journeyId;

  /// Suggested last ayah. Without it, the end of today's portion.
  final AyahRef? upTo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return SubPage(
      title: l10n.khatmRecord,
      body: switch ((
        ref.watch(quranContentProvider),
        ref.watch(khatmOverviewProvider(journeyId)),
      )) {
        (AsyncValue(value: final content?), AsyncValue(value: final khatm?)) =>
          khatm.journey.status == KhatmStatus.active &&
                  khatm.plan.pace != KhatmPace.notStarted
              ? _Form(content: content, khatm: khatm, upTo: upTo)
              : _Unavailable(completed: khatm.plan.isFinished),
        (AsyncValue(hasError: true), _) ||
        (_, AsyncValue(hasError: true)) => LoadError(
          onRetry: () => ref
            ..invalidate(quranContentProvider)
            ..invalidate(khatmJourneysProvider)
            ..invalidate(khatmReadingsProvider),
        ),
        (AsyncValue(hasValue: true), AsyncValue(hasValue: true)) => Center(
          child: Text(l10n.pageNotFound),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Unavailable extends StatelessWidget {
  const _Unavailable({required this.completed});

  final bool completed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceL),
        child: Text(
          completed ? l10n.khatmCompletedMessage : l10n.khatmNotActive,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.content, required this.khatm, required this.upTo});

  final QuranContent content;
  final KhatmOverview khatm;
  final AyahRef? upTo;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  late final AyahRef _initial = _suggestion();
  late AyahRef? _choice = _initial;
  bool _saving = false;

  AyahRef _suggestion() {
    final content = widget.content;
    final plan = widget.khatm.plan;
    final wanted = widget.upTo;
    if (wanted != null && content.contains(wanted)) return wanted;
    return content.refAt(
      plan.isTodayDone ? plan.ayahsRead : plan.goalAyahs - 1,
    );
  }

  Future<void> _confirm(AyahRef upTo) async {
    // Also blocks a second tap while the first one is being saved.
    setState(() => _saving = true);
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    var result = RecordReadingResult.notActive;
    final done = await tryToSave(context, () async {
      result = await ref.read(recordKhatmReadingProvider)(
        journeyId: widget.khatm.journey.id,
        upTo: upTo,
        content: widget.content,
        today: ref.read(currentDateProvider),
      );
    });
    if (!mounted) return;
    if (!done) {
      setState(() => _saving = false);
      return;
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text(switch (result) {
          RecordReadingResult.saved => l10n.khatmRecorded,
          RecordReadingResult.completed => l10n.khatmCompletedMessage,
          RecordReadingResult.alreadyRead => l10n.khatmRecordAlready(
            ayahLabel(context, widget.content, upTo),
          ),
          RecordReadingResult.notActive => l10n.khatmNotActive,
        }),
      ),
    );
    leavePage(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = widget.content;
    final read = widget.khatm.plan.ayahsRead;
    final choice = _choice;
    final end = choice == null ? null : content.indexOf(choice) + 1;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.maxContentWidth,
        ),
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          children: [
            Text(l10n.khatmRecordHint),
            const SizedBox(height: AppDimensions.spaceM),
            AyahPicker(
              surahs: surahChoices(context, content),
              initial: (surah: _initial.surah, ayah: _initial.ayah),
              onChanged: (value) => setState(
                () => _choice = value == null
                    ? null
                    : AyahRef(value.surah, value.ayah),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceM),
            if (end != null) _Preview(content: content, read: read, end: end),
            const SizedBox(height: AppDimensions.spaceL),
            FilledButton.icon(
              onPressed: _saving || end == null || end <= read
                  ? null
                  : () => _confirm(choice!),
              icon: const Icon(Icons.check),
              label: Text(l10n.khatmRecordConfirm),
            ),
          ],
        ),
      ),
    );
  }
}

/// The range between the journey's progress and the chosen ayah.
class _Preview extends StatelessWidget {
  const _Preview({
    required this.content,
    required this.read,
    required this.end,
  });

  final QuranContent content;
  final int read;
  final int end;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final strong = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    String label(int index) =>
        ayahLabel(context, content, content.refAt(index));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: end <= read
            ? Text(l10n.khatmRecordAlready(label(read - 1)))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.khatmRecordFrom(label(read)), style: strong),
                  Text(l10n.khatmRecordTo(label(end - 1)), style: strong),
                  const SizedBox(height: 4),
                  Text(
                    l10n.quranPlaceLine(
                      formatPages(
                        context,
                        content.pagesCompletedBy(end) -
                            content.pagesCompletedBy(read),
                      ),
                      formatAyahs(context, end - read),
                    ),
                  ),
                  if (end == content.ayahCount) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.khatmRecordFinishes,
                      style: TextStyle(color: theme.colorScheme.primary),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
