import 'package:drift/drift.dart';

import '../../../core/clock.dart';
import '../../../core/database/app_database.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._db, this._now);

  // the only row, written when the database is created.
  static const _rowId = 1;

  final AppDatabase _db;
  final Clock _now;

  @override
  Stream<AppSettings> watch() {
    final query = _db.select(_db.appSettingsTable)
      ..where((s) => s.id.equals(_rowId));
    return query.watchSingle().map(
      (row) => AppSettings(unit: row.unit, restSeconds: row.restSeconds),
    );
  }

  @override
  Future<void> save(AppSettings settings) async {
    final changed =
        await (_db.update(
          _db.appSettingsTable,
        )..where((s) => s.id.equals(_rowId))).write(
          AppSettingsTableCompanion(
            unit: Value(settings.unit),
            restSeconds: Value(settings.restSeconds),
            updatedAt: Value(_now()),
          ),
        );
    if (changed == 0) {
      throw StateError('settings row is missing');
    }
  }
}
