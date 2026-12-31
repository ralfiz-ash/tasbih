import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/calendar/calendar_preferences.dart';
import '../../../core/calendar/calendar_providers.dart';
import '../../../core/calendar/hijri_calendar_type.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/localization/number_format.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/settings/app_settings_provider.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/hijri_date_text.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../app_update/app_update_providers.dart';
import '../../app_update/app_update_tile.dart';
import '../../privacy/delete_my_data_tile.dart';
import '../../privacy/feedback.dart';
import '../../quran/domain/quran_text_size.dart';
import '../../quran/quran_providers.dart';
import '../../quran/quran_text_size_sheet.dart';
import 'default_goal_field.dart';
import 'user_name_field.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings =
        ref.watch(appSettingsProvider).value ?? const AppSettings();
    final repository = ref.watch(appSettingsRepositoryProvider);

    return SubPage(
      title: l10n.navSettings,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxContentWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.all(AppDimensions.spaceM),
            children: [
              _Section(
                title: l10n.settingsProfile,
                children: [
                  ListTile(
                    leading: const Icon(Icons.person_outline),
                    title: Text(settings.userName ?? ''),
                    subtitle: Text(l10n.changeName),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(l10n.changeName),
                        scrollable: true,
                        content: UserNameField(
                          submitLabel: l10n.save,
                          initialName: settings.userName ?? '',
                          onSaved: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              _Section(
                title: l10n.navDhikr,
                children: [
                  ListTile(
                    leading: const Icon(Icons.flag_outlined),
                    title: Text(l10n.defaultDailyGoal),
                    subtitle: Text(
                      formatCount(context, settings.defaultDailyGoal),
                    ),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(l10n.defaultDailyGoal),
                        scrollable: true,
                        content: DefaultGoalField(
                          initialGoal: settings.defaultDailyGoal,
                          onSaved: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const _QuranSection(),
              _Section(
                title: l10n.settingsAppearance,
                children: [
                  _Choices(
                    selected: settings.appearance,
                    options: {
                      AppAppearance.system: l10n.followDevice,
                      AppAppearance.light: l10n.appearanceLight,
                      AppAppearance.dark: l10n.appearanceDark,
                    },
                    onSelected: (value) =>
                        _save(context, () => repository.setAppearance(value)),
                  ),
                ],
              ),
              _Section(
                title: l10n.settingsLanguage,
                children: [
                  _Choices(
                    selected: settings.languageCode,
                    options: {
                      null: l10n.followDevice,
                      // Languages are named in themselves, not translated.
                      'en': 'English',
                      'ar': 'العربية',
                    },
                    onSelected: (value) =>
                        _save(context, () => repository.setLanguage(value)),
                  ),
                ],
              ),
              const _HijriSection(),
              _Section(
                title: l10n.settingsHelp,
                children: [
                  ListTile(
                    leading: const Icon(Icons.help_outline),
                    title: Text(l10n.showIntroduction),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        unawaited(context.push(AppRoutes.introduction)),
                  ),
                  ListTile(
                    leading: const Icon(Icons.mail_outline),
                    title: Text(l10n.sendFeedback),
                    subtitle: Text(l10n.sendFeedbackHint),
                    onTap: () => unawaited(writeFeedback(context, ref)),
                  ),
                ],
              ),
              _Section(
                title: l10n.settingsPrivacy,
                children: [
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: Text(l10n.privacyPolicy),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        unawaited(context.push(AppRoutes.privacyPolicy)),
                  ),
                  const DeleteMyDataTile(),
                ],
              ),
              const _AboutSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuranSection extends ConsumerWidget {
  const _QuranSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final size = ref.watch(quranTextSizeProvider).value ?? QuranTextSize.medium;

    return _Section(
      title: l10n.navQuran,
      children: [
        ListTile(
          leading: const Icon(Icons.format_size),
          title: Text(l10n.quranTextSize),
          subtitle: Text(quranTextSizeLabel(context, size)),
          trailing: const Icon(Icons.edit_outlined),
          onTap: () => showQuranTextSizeSheet(context, preview: true),
        ),
      ],
    );
  }
}

class _AboutSection extends ConsumerWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final version = ref.watch(appVersionProvider).value;

    return _Section(
      title: l10n.settingsAbout,
      children: [
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(
            l10n.aboutTitle,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: version == null ? null : Text(l10n.appVersion(version)),
        ),
        const AppUpdateTile(),
      ],
    );
  }
}

class _HijriSection extends ConsumerWidget {
  const _HijriSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final preferences = ref.watch(calendarPreferencesProvider).value;
    // Changing defaults before the saved values arrive would overwrite them.
    if (preferences == null) return const SizedBox.shrink();

    void save(CalendarPreferences changed) => _save(
      context,
      () => ref.read(calendarPreferencesRepositoryProvider).save(changed),
    );
    final days = preferences.adjustmentDays;
    const max = CalendarPreferences.maxAdjustmentDays;

    return _Section(
      title: l10n.settingsHijri,
      children: [
        ListTile(
          leading: const Icon(Icons.calendar_month_outlined),
          title: HijriDateText(
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        ListTile(
          title: Text(l10n.hijriAdjustment),
          subtitle: Text(l10n.hijriAdjustmentHint),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: days > -max
                    ? () => save(preferences.copyWith(adjustmentDays: days - 1))
                    : null,
                tooltip: l10n.decrease,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                '${days > 0 ? '+' : ''}${formatCount(context, days)}',
                // The sign belongs before the number in Arabic too.
                textDirection: TextDirection.ltr,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              IconButton(
                onPressed: days < max
                    ? () => save(preferences.copyWith(adjustmentDays: days + 1))
                    : null,
                tooltip: l10n.increase,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(l10n.hijriMethod),
        ),
        _Choices(
          selected: preferences.calendarType,
          options: {
            HijriCalendarType.ummAlQura: l10n.hijriUmmAlQura,
            HijriCalendarType.civil: l10n.hijriCivil,
          },
          onSelected: (type) => save(preferences.copyWith(calendarType: type)),
        ),
        SwitchListTile(
          title: Text(l10n.hijriArabicMonths),
          value: preferences.useArabicMonthNames,
          onChanged: (value) =>
              save(preferences.copyWith(useArabicMonthNames: value)),
        ),
      ],
    );
  }
}

Future<void> _save(BuildContext context, Future<void> Function() save) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context).saveFailed;
  try {
    await save();
  } on StorageException {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spaceL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spaceS),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _Choices<T> extends StatelessWidget {
  const _Choices({
    required this.selected,
    required this.options,
    required this.onSelected,
  });

  final T selected;
  final Map<T, String> options;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spaceM),
      child: Wrap(
        spacing: AppDimensions.spaceS,
        runSpacing: AppDimensions.spaceS,
        children: [
          for (final MapEntry(key: value, value: label) in options.entries)
            ChoiceChip(
              label: Text(label),
              selected: value == selected,
              onSelected: (_) => onSelected(value),
            ),
        ],
      ),
    );
  }
}
