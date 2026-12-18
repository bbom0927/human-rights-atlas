import 'package:flutter/material.dart';

import '../data/uhri_data_service.dart';

class UhriRecordsPage extends StatefulWidget {
  final String countryName;
  final String countryCode;
  final UhriDataService service;
  final bool recommendations;

  const UhriRecordsPage({
    super.key,
    required this.countryName,
    required this.countryCode,
    required this.service,
    required this.recommendations,
  });

  @override
  State<UhriRecordsPage> createState() => _UhriRecordsPageState();
}

class _UhriRecordsPageState extends State<UhriRecordsPage> {
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.recommendations
        ? widget.service.loadRecommendations(widget.countryCode)
        : widget.service.loadReviews(widget.countryCode);
  }

  // UHRI 원문에 포함된 HTML 태그를 제거하고 문단 구분은 유지한다.
  String _cleanHtml(String value) {
    var text = value;

    text = text.replaceAll(
      RegExp(r'<\s*br\s*/?\s*>', caseSensitive: false),
      '\n',
    );
    text = text.replaceAll(
      RegExp(
        r'</\s*(p|div|h[1-6]|li|ul|ol|blockquote|tr)\s*>',
        caseSensitive: false,
      ),
      '\n',
    );
    text = text.replaceAll(
      RegExp(r'<[^>]*>', caseSensitive: false),
      '',
    );

    const entities = {
      '&nbsp;': ' ',
      '&amp;': '&',
      '&lt;': '<',
      '&gt;': '>',
      '&quot;': '"',
      '&apos;': "'",
      '&#39;': "'",
      '&ndash;': '–',
      '&mdash;': '—',
      '&lsquo;': '‘',
      '&rsquo;': '’',
      '&ldquo;': '“',
      '&rdquo;': '”',
    };

    entities.forEach((entity, replacement) {
      text = text.replaceAll(entity, replacement);
    });

    // &#123; 및 &#x1F600; 형태의 숫자 문자 참조 처리
    text = text.replaceAllMapped(
      RegExp(r'&#(x[0-9a-fA-F]+|[0-9]+);'),
      (match) {
        final raw = match.group(1)!;
        final codePoint = raw.startsWith('x')
            ? int.tryParse(raw.substring(1), radix: 16)
            : int.tryParse(raw);

        if (codePoint == null ||
            codePoint < 0 ||
            codePoint > 0x10FFFF) {
          return match.group(0)!;
        }

        return String.fromCharCode(codePoint);
      },
    );

    text = text.replaceAll(RegExp(r'[ \t]+\n'), '\n');
    text = text.replaceAll(RegExp(r'\n[ \t]+'), '\n');
    text = text.replaceAll(RegExp(r'\n{3,}'), '\n\n');

    return text.trim();
  }

  String _formatDate(String value) {
    if (value.isEmpty) return '';
    // YYYY-MM-DD 이후의 시간 정보는 화면에서 생략한다.
    if (value.length >= 10) return value.substring(0, 10);
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final title =
        widget.recommendations ? '국가별 권고사항' : '이행 및 심의 현황';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF142B3B),
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.countryName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF142B3B),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  widget.recommendations
                      ? '국제 인권기구가 제시한 권고사항'
                      : '국제 인권기구의 심의 및 관찰 기록',
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF83B9AE),
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return const Center(
                    child: Text('자료를 불러오지 못했습니다.'),
                  );
                }

                final records = snapshot.data ?? [];

                if (records.isEmpty) {
                  return const Center(
                    child: Text('등록된 자료가 없습니다.'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: records.length,
                  itemBuilder: (context, index) {
                    final record = records[index];
                    final body = record['body']?.toString() ?? '';
                    final date = _formatDate(
                      record['date']?.toString() ?? '',
                    );
                    final symbol = record['symbol']?.toString() ?? '';
                    final rawText = record['text']?.toString() ?? '';
                    final text = _cleanHtml(rawText);

                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(
                          color: Color(0xFFE5E9E6),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (body.isNotEmpty)
                              Text(
                                body,
                                style: const TextStyle(
                                  color: Color(0xFF568F83),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            if (symbol.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                symbol,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                            if (date.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: Text(
                                  date,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 10),
                            SelectableText(
                              text.isEmpty ? '내용이 없습니다.' : text,
                              style: const TextStyle(
                                fontSize: 13,
                                height: 1.6,
                                color: Color(0xFF142B3B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
