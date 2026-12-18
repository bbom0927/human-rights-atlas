
import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';


class UhriDataService {
  static final Map<String, List<Map<String, dynamic>>> _cache = {};

  /// 선택한 국가의 UHRI 자료 불러오기
  Future<List<Map<String, dynamic>>> loadCountryData(
      String countryCode,
      ) async {
    final code = countryCode.toUpperCase();

    // 이미 불러온 국가라면 저장된 자료 사용
    if (_cache.containsKey(code)) {
      return _cache[code]!;
    }

    try {
      final data = await rootBundle.load(
        'assets/data/uhri_by_country/$code.jsonl.gz',
      );

      // GZIP 압축 해제
      final compressed = Uint8List.sublistView(data);
      final decompressed = GZipDecoder().decodeBytes(compressed);

      // JSONL 한 줄씩 읽기
      final text = utf8.decode(decompressed);
      final records = <Map<String, dynamic>>[];

      for (final line in const LineSplitter().convert(text)) {
        if (line.trim().isEmpty) continue;

        final record = jsonDecode(line) as Map<String, dynamic>;
        records.add(record);
      }

      _cache[code] = records;
      return records;
    } catch (e) {
      debugPrint('UHRI 데이터 로딩 오류 ($code): $e');
      return [];
    }
  }

  /// 권고사항만 가져오기
  Future<List<Map<String, dynamic>>> loadRecommendations(
      String countryCode,
      ) async {
    final records = await loadCountryData(countryCode);

    return records.where((record) {
      return record['type'] == '- Recommendations';
    }).toList();
  }

  /// 심의 및 관찰 자료 가져오기
  Future<List<Map<String, dynamic>>> loadReviews(
      String countryCode,
      ) async {
    final records = await loadCountryData(countryCode);

    return records.where((record) {
      return record['type'] == '- Concerns/Observations' ||
          record['type'] == '- Issues';
    }).toList();
  }
}

