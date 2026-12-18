
import 'package:flutter/material.dart';

import '../data/app_database.dart';
import '../data/treaty_data.dart';
import '../models/treaty.dart' as model;
import 'treaty_detail_page.dart';

class TreatyDatabasePage extends StatefulWidget {
  final AppDatabase database;

  const TreatyDatabasePage({super.key, required this.database});

  @override
  State<TreatyDatabasePage> createState() => _TreatyDatabasePageState();
}

class _TreatyDatabasePageState extends State<TreatyDatabasePage> {
  late Future<List<TreatyRecord>> _future;
  String _category = '전체';

  static const navy = Color(0xFF142B3B);
  static const teal = Color(0xFF83B9AE);
  static const ivory = Color(0xFFF7F6F0);

  @override
  void initState() {
    super.initState();
    _future = widget.database.select(widget.database.treaties).get();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['전체', ...{for (final t in treatyList) t.category}];

    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Treaty Database'),
      ),
      body: FutureBuilder<List<TreatyRecord>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: teal),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('조약 데이터를 불러오지 못했습니다.'),
            );
          }

          final records = snapshot.data ?? [];

          final visible = records.where((record) {
            final matches = treatyList.where(
              (t) => t.id == record.code,
            );

            if (matches.isEmpty) return false;

            return _category == '전체' ||
                matches.first.category == _category;
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 22, 20, 8),
                child: Text(
                  '국제인권조약 데이터베이스',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  '주요 국제인권조약의 목적과 채택·발효 정보를 확인할 수 있습니다.',
                  style: TextStyle(
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(
                height: 62,
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  scrollDirection: Axis.horizontal,
                  children: categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: _category == category,
                        onSelected: (_) {
                          setState(() => _category = category);
                        },
                        selectedColor: teal,
                      ),
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                child: visible.isEmpty
                    ? const Center(
                        child: Text('등록된 조약이 없습니다.'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          16, 0, 16, 20,
                        ),
                        itemCount: visible.length,
                        itemBuilder: (context, index) {
                          final record = visible[index];

                          final local = treatyList.firstWhere(
                            (t) => t.id == record.code,
                          );

                          return Card(
                            color: Colors.white,
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              title: Text(
                                local.abbreviation,
                                style: const TextStyle(
                                  color: teal,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      local.name,
                                      style: const TextStyle(
                                        color: navy,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      local.category,
                                      style: const TextStyle(
                                        color: Colors.black54,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '채택 ${local.adoptionDate}  ·  발효 ${local.entryIntoForce}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: navy,
                              ),
                              onTap: () {
                                final detail = model.Treaty(
                                  id: local.id,
                                  name: local.name,
                                  abbreviation: local.abbreviation,
                                  category: local.category,
                                  description: local.description,
                                  adoptionDate: local.adoptionDate,
                                  entryIntoForce: local.entryIntoForce,
                                  officialUrl: local.officialUrl,
                                );

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TreatyDetailPage(
                                      treaty: detail,
                                      countryName: '전체 데이터베이스',
                                      status:
                                          '국가별 비준 현황은 Country Explorer에서 확인할 수 있습니다.',
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
