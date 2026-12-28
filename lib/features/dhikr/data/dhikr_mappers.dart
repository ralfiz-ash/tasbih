import '../../../core/database/app_database.dart';
import '../domain/dhikr_counter.dart';
import '../domain/dhikr_daily_record.dart';
import '../domain/dhikr_preset.dart';
import '../domain/dhikr_session.dart';

extension DhikrCounterMapper on DhikrCounterRow {
  DhikrCounter toEntity() => DhikrCounter(
    id: id,
    name: name,
    arabicText: arabicText,
    transliteration: transliteration,
    meaning: meaning,
    totalCount: totalCount,
    dailyLimitEnabled: dailyLimitEnabled,
    dailyLimit: dailyLimit,
    targetLimitEnabled: targetLimitEnabled,
    targetLimit: targetLimit,
    isArchived: isArchived,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension DhikrDailyRecordMapper on DhikrDailyRecordRow {
  DhikrDailyRecord toEntity() => DhikrDailyRecord(
    id: id,
    counterId: counterId,
    localDate: localDate,
    count: count,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension DhikrSessionMapper on DhikrSessionRow {
  DhikrSession toEntity() => DhikrSession(
    id: id,
    counterId: counterId,
    startedAt: startedAt,
    endedAt: endedAt,
    count: count,
    createdAt: createdAt,
  );
}

extension DhikrPresetMapper on DhikrPresetRow {
  DhikrPreset toEntity() => DhikrPreset(
    id: id,
    name: name,
    arabicText: arabicText,
    transliteration: transliteration,
    meaning: meaning,
    category: DhikrCategory.values.byName(category),
    sortOrder: sortOrder,
    isActive: isActive,
  );
}
