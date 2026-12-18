import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/services.dart';

import '../models/treaty.dart' as model;

part 'app_database.g.dart';

// 국가
class Countries extends Table {
  TextColumn get code => text()();
  TextColumn get nameEn => text()();
  TextColumn get nameKo => text().nullable()();

  @override
  Set<Column> get primaryKey => {code};
}

// 인권 조약
@DataClassName('TreatyRecord')
class Treaties extends Table {
  TextColumn get code => text()();
  TextColumn get name => text()();
  TextColumn get nameKo => text().nullable()();
  TextColumn get abbreviation => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get adoptedDate => text().nullable()();
  TextColumn get entryIntoForceDate => text().nullable()();
  TextColumn get officialUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {code};
}

// 조약 조항
class TreatyArticles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get treatyCode => text()();
  TextColumn get articleNumber => text()();
  TextColumn get title => text().nullable()();
  TextColumn get content => text()();
  TextColumn get sourceUrl => text().nullable()();
}

// 비준 현황
class Ratifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get countryCode => text()();
  TextColumn get treatyCode => text()();
  TextColumn get status => text()();
  TextColumn get signatureDate => text().nullable()();
  TextColumn get ratificationDate => text().nullable()();
  TextColumn get entryIntoForceDate => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
}

// 유보 및 선언
class Reservations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get countryCode => text()();
  TextColumn get treatyCode => text()();
  TextColumn get type => text()();
  TextColumn get content => text()();
  TextColumn get date => text().nullable()();
  TextColumn get sourceUrl => text().nullable()();
}

// 국제 권고
class Recommendations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get countryCode => text()();
  TextColumn get treatyCode => text().nullable()();
  TextColumn get body => text().nullable()();
  TextColumn get content => text()();
  TextColumn get responseStatus => text().nullable()();
  TextColumn get sourceUrl => text().nullable()();
}

// 국가별 심의 기록
class Reviews extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get countryCode => text()();
  TextColumn get treatyCode => text()();
  TextColumn get reviewDate => text().nullable()();
  TextColumn get documentUrl => text().nullable()();
  TextColumn get summary => text().nullable()();
}

// 데이터 출처
class Sources extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get url => text()();
  TextColumn get dataType => text()();
  TextColumn get lastChecked => text().nullable()();
}

// 동기화 기록
class SyncLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sourceName => text()();
  TextColumn get syncedAt => text()();
  TextColumn get result => text()();
  TextColumn get message => text().nullable()();
}

// 즐겨찾기
class Favorites extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get itemType => text()();
  TextColumn get itemCode => text()();
  TextColumn get createdAt => text()();
}

@DriftDatabase(
  tables: [
    Countries,
    Treaties,
    TreatyArticles,
    Ratifications,
    Reservations,
    Recommendations,
    Reviews,
    Sources,
    SyncLogs,
    Favorites,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
    driftDatabase(
      name: 'human_rights_app',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    ),
  );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.renameColumn(treaties, 'nameEn', treaties.name);
        await m.addColumn(treaties, treaties.abbreviation);
        await m.addColumn(treaties, treaties.description);
        await m.addColumn(treaties, treaties.entryIntoForceDate);
      }
    },
  );

  // 기존 조약 목록 저장
  Future<void> saveTreatyList(List<model.Treaty> items) async {
    for (final item in items) {
      await into(treaties).insertOnConflictUpdate(
        TreatiesCompanion.insert(
          code: item.id,
          name: item.name,
          abbreviation: Value(item.abbreviation),
          category: Value(item.category),
          description: Value(item.description),
          adoptedDate: Value(item.adoptionDate),
          entryIntoForceDate: Value(item.entryIntoForce),
          officialUrl: Value(item.officialUrl),
        ),
      );
    }
  }

  // CSV 비준 현황 가져오기
  Future<void> importRatifications() async {
    const files = {
      'hr_status_cat.csv': 'CAT',
      'hr_status_cedaw.csv': 'CEDAW',
      'hr_status_cped.csv': 'CPED',
      'hr_status_crc.csv': 'CRC',
      'hr_status_crpd.csv': 'CRPD',
      'hr_status_iccpr.csv': 'ICCPR',
      'hr_status_iccpr_op1.csv': 'ICCPR-OP1',
      'hr_status_iccpr_op2.csv': 'ICCPR-OP2',
      'hr_status_icerd.csv': 'CERD',
      'hr_status_icescr.csv': 'ICESCR',
      'hr_status_icescr_op.csv': 'ICESCR-OP',
      'hr_status_icmw.csv': 'ICRMW',
      'hr_status_opcat.csv': 'OPCAT',
      'hr_status_op_cedaw.csv': 'OP-CEDAW',
      'hr_status_op_crc_ac.csv': 'CRC-OP-AC',
      'hr_status_op_crc_ic.csv': 'CRC-OP-IC',
      'hr_status_op_crc_sc.csv': 'CRC-OP-SC',
      'hr_status_op_crpd.csv': 'OP-CRPD',
    };

    final entries = <RatificationsCompanion>[];
    final now = DateTime.now().toIso8601String();

    for (final file in files.entries) {
      final csvText = await rootBundle.loadString(
        'assets/data/ratifications/${file.key}',
      );

      final rows = Csv().decode(csvText);

      for (final row in rows.skip(1)) {
        if (row.length < 7) continue;

        final countryCode = row[0]
            .toString()
            .replaceAll('\uFEFF', '')
            .trim()
            .toUpperCase();

        if (countryCode.isEmpty) continue;

        final isParty = row[2].toString().trim() == '1';
        final isSignatory = row[4].toString().trim() == '1';
        final year = row[3].toString().trim();

        final status = isParty
            ? '당사국'
            : isSignatory
            ? '서명국'
            : '미가입';

        entries.add(
          RatificationsCompanion.insert(
            countryCode: countryCode,
            treatyCode: file.value,
            status: status,
            ratificationDate: Value(
              isParty && year.isNotEmpty ? year : null,
            ),
            updatedAt: Value(now),
          ),
        );
      }
    }

    if (entries.isNotEmpty) {
      await transaction(() async {
        await delete(ratifications).go();
        await batch((batch) {
          batch.insertAll(ratifications, entries);
        });
      });
    }

    print('비준 데이터 ${entries.length}건 저장 완료');
  }
}
