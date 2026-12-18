
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/treaty.dart';

class TreatyDetailPage extends StatelessWidget {
  final Treaty treaty;
  final String countryName;
  final String status;
  final String? ratificationDate;

  const TreatyDetailPage({
    super.key,
    required this.treaty,
    required this.countryName,
    required this.status,
    this.ratificationDate,
  });

  static const Color navy = Color(0xFF142B3B);
  static const Color teal = Color(0xFF83B9AE);
  static const Color ivory = Color(0xFFF7F6F0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(treaty.abbreviation),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            treaty.category,
            style: const TextStyle(
              color: teal,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            treaty.name,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 20),

          _section(
            '협약 개요',
            treaty.description,
          ),

          _section(
            '채택일',
            treaty.adoptionDate,
          ),

          _section(
            '발효일',
            treaty.entryIntoForce,
          ),

          _section(
            '$countryName 가입 현황',
            status,
          ),

          _section(
            '비준·가입 연도',
            ratificationDate == null ||
                ratificationDate!.isEmpty
                ? '등록된 정보 없음'
                : ratificationDate!,
          ),

          const SizedBox(height: 12),

          const Text(
            'UN 공식 문서',
            style: TextStyle(
              color: navy,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.link, color: teal),
                const SizedBox(width: 10),
                Expanded(
                  child: SelectableText(
                    treaty.officialUrl,
                    style: const TextStyle(
                      fontSize: 12,
                      color: navy,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(text: treaty.officialUrl),
                    );

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('공식 문서 주소를 복사했어.'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, String content) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content.isEmpty ? '정보 없음' : content,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

