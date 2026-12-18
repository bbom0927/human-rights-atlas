
import 'package:flutter/material.dart';

import '../data/app_database.dart';

class GlobalMonitoringPage extends StatefulWidget {
  final AppDatabase database;

  const GlobalMonitoringPage({
    super.key,
    required this.database,
  });

  @override
  State<GlobalMonitoringPage> createState() =>
      _GlobalMonitoringPageState();
}

class _GlobalMonitoringPageState
    extends State<GlobalMonitoringPage> {
  late Future<_MonitoringData> _future;

  static const navy = Color(0xFF142B3B);
  static const teal = Color(0xFF83B9AE);
  static const ivory = Color(0xFFF7F6F0);

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_MonitoringData> _load() async {
    final ratifications = await widget.database
        .select(widget.database.ratifications)
        .get();

    final treaties = await widget.database
        .select(widget.database.treaties)
        .get();

    final countries = await widget.database
        .select(widget.database.countries)
        .get();

    final countryCodes =
        ratifications.map((r) => r.countryCode).toSet();

    final treatyCounts = <String, int>{};
    final datedCounts = <String, int>{};

    for (final row in ratifications) {
      treatyCounts[row.treatyCode] =
          (treatyCounts[row.treatyCode] ?? 0) + 1;

      if ((row.ratificationDate ?? '').trim().isNotEmpty) {
        datedCounts[row.treatyCode] =
            (datedCounts[row.treatyCode] ?? 0) + 1;
      }
    }

    return _MonitoringData(
      ratificationRows: ratifications.length,
      countryCount: countryCodes.length,
      countryTableCount: countries.length,
      treatyCount: treaties.length,
      treatyCounts: treatyCounts,
      datedCounts: datedCounts,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Global Monitoring'),
      ),
      body: FutureBuilder<_MonitoringData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: teal),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('모니터링 데이터를 불러오지 못했습니다.'),
            );
          }

          final data = snapshot.data!;
          final codes = data.treatyCounts.keys.toList()..sort();

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Global Human Rights Monitoring',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                '국제인권조약 비준 데이터의 범위와 국가별 참여 현황을 요약합니다.',
                style: TextStyle(
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _metric(
                    '비준 데이터 행',
                    '${data.ratificationRows}',
                  ),
                  _metric(
                    '데이터에 포함된 국가',
                    '${data.countryCount}',
                  ),
                  _metric(
                    '등록 조약',
                    '${data.treatyCount}',
                  ),
                ],
              ),

              const SizedBox(height: 26),

              const Text(
                '조약별 데이터 현황',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                '각 조약의 비준 자료 행 수와 비준일이 기록된 행 수입니다. 비준일 미기재가 곧 미가입을 뜻하지는 않습니다.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 12),

              ...codes.map((code) {
                final total =
                    data.treatyCounts[code] ?? 0;

                final dated =
                    data.datedCounts[code] ?? 0;

                final ratio =
                    total == 0 ? 0.0 : dated / total;

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              code,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: navy,
                              ),
                            ),
                            Text(
                              '$dated / $total',
                              style: const TextStyle(
                                color: navy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: ratio,
                            minHeight: 8,
                            backgroundColor:
                                const Color(0xFFE8ECE9),
                            color: teal,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          '비준일 기록 비율',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 18),

              const Text(
                '자료 해석 시 유의사항',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                '이 화면은 현재 앱에 저장된 조약 비준 자료를 집계한 교육용 요약입니다. 비준일 기록 비율은 조약 이행률이나 인권 상황의 개선 정도를 나타내지 않습니다. 국제기구의 권고·심의 기록도 별도의 자료로 해석해야 합니다.',
                style: TextStyle(
                  color: Colors.black87,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                '국가 테이블 등록 수: ${data.countryTableCount}',
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 11,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _metric(String label, String value) {
    return Container(
      width: 145,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class _MonitoringData {
  final int ratificationRows;
  final int countryCount;
  final int countryTableCount;
  final int treatyCount;
  final Map<String, int> treatyCounts;
  final Map<String, int> datedCounts;

  const _MonitoringData({
    required this.ratificationRows,
    required this.countryCount,
    required this.countryTableCount,
    required this.treatyCount,
    required this.treatyCounts,
    required this.datedCounts,
  });
}
