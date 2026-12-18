
import 'dart:convert';

import 'package:example6/data/app_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../data/treaty_data.dart';
import 'treaty_detail_page.dart';
import '../data/uhri_data_service.dart';
import 'uhri_records_page.dart';

const Color mapNavy = Color(0xFF142B3B);
const Color mapTeal = Color(0xFF83B9AE);
const Color mapIvory = Color(0xFFF7F6F0);

class CountryFeature {
  final String name;
  final String alpha2;
  final String alpha3;

  const CountryFeature({
    required this.name,
    required this.alpha2,
    required this.alpha3,
  });
}

class CountryMapPage extends StatefulWidget {
  final AppDatabase database;

  const CountryMapPage({
    super.key,
    required this.database,
  });

  @override
  State<CountryMapPage> createState() => _CountryMapPageState();
}

class _CountryMapPageState extends State<CountryMapPage> {
  final UhriDataService _uhriService = UhriDataService();
  final LayerHitNotifier<CountryFeature> _hitNotifier =
  ValueNotifier(null);

  List<Polygon<CountryFeature>> _polygons = [];
  CountryFeature? _selectedCountry;

  List<TreatyRecord> _treaties = [];
  List<Ratification> _ratifications = [];

  bool _isLoadingTreaties = false;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  Future<void> _loadCountries() async {
    try {
      final jsonText = await rootBundle.loadString(
        'assets/data/countries_simplified.json',
      );

      final data = jsonDecode(jsonText) as Map<String, dynamic>;
      final features = data['features'] as List<dynamic>;

      final List<Polygon<CountryFeature>> polygons = [];

      for (final feature in features) {
        final properties =
        feature['properties'] as Map<String, dynamic>;

        final geometry =
        feature['geometry'] as Map<String, dynamic>?;

        if (geometry == null) continue;

        final country = CountryFeature(
          name: properties['name']?.toString() ?? 'Unknown',
          alpha2:
          properties['ISO3166-1-Alpha-2']?.toString() ?? '-99',
          alpha3:
          properties['ISO3166-1-Alpha-3']?.toString() ?? '-99',
        );

        final type = geometry['type'];
        final coordinates = geometry['coordinates'];

        if (type == 'Polygon') {
          _addPolygon(polygons, coordinates, country);
        } else if (type == 'MultiPolygon') {
          for (final polygonCoordinates in coordinates) {
            _addPolygon(
              polygons,
              polygonCoordinates,
              country,
            );
          }
        }
      }

      if (!mounted) return;

      setState(() {
        _polygons = polygons;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  void _addPolygon(
      List<Polygon<CountryFeature>> result,
      dynamic coordinates,
      CountryFeature country,
      ) {
    if (coordinates is! List || coordinates.isEmpty) return;

    final outerRing = _convertRing(coordinates[0]);

    if (outerRing.length < 3) return;

    final holes = <List<LatLng>>[];

    for (var i = 1; i < coordinates.length; i++) {
      final hole = _convertRing(coordinates[i]);

      if (hole.length >= 3) {
        holes.add(hole);
      }
    }

    result.add(
      Polygon<CountryFeature>(
        points: outerRing,
        holePointsList: holes,
        color: const Color(0xFF244657),
        borderColor: const Color(0xFF83B9AE),
        borderStrokeWidth: 0.2,
        hitValue: country,
      ),
    );
  }

  List<LatLng> _convertRing(dynamic ring) {
    if (ring is! List) return [];

    return ring.map<LatLng>((point) {
      final longitude = (point[0] as num).toDouble();
      final latitude = (point[1] as num).toDouble();

      return LatLng(latitude, longitude);
    }).toList();
  }

  void _selectCountry() {
    final result = _hitNotifier.value;

    if (result == null || result.hitValues.isEmpty) return;

    final country = result.hitValues.last;

    setState(() {
      _selectedCountry = country;
      _treaties = [];
      _ratifications = [];
    });

    _loadTreatyStatus(country);
  }

  Future<void> _loadTreatyStatus(CountryFeature country) async {
    setState(() {
      _isLoadingTreaties = true;
    });

    try {
      final treaties =
      await widget.database.select(widget.database.treaties).get();

      final ratifications = await (
          widget.database.select(widget.database.ratifications)
            ..where((r) => r.countryCode.equals(country.alpha2))
      ).get();

      if (!mounted ||
          _selectedCountry?.alpha3 != country.alpha3) {
        return;
      }

      setState(() {
        _treaties = treaties;
        _ratifications = ratifications;
        _isLoadingTreaties = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoadingTreaties = false;
      });

      debugPrint('비준 현황 조회 오류: $e');
    }
  }

  @override
  void dispose() {
    _hitNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mapIvory,
      appBar: AppBar(
        backgroundColor: mapIvory,
        foregroundColor: mapNavy,
        elevation: 0,
        title: const Text(
          'COUNTRY EXPLORER',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _buildMap(),
          ),
          _buildCountryPanel(),
        ],
      ),
    );
  }

  Widget _buildMap() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: mapTeal),
            SizedBox(height: 16),
            Text('Loading world map...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '지도를 불러오지 못했어.\n$_errorMessage',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ColoredBox(
      color: const Color(0xFF102B3B),
      child: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(15, 0),
          initialZoom: 1.2,
          minZoom: 1.0,
          maxZoom: 7,
        ),
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _selectCountry,
            child: PolygonLayer<CountryFeature>(
              polygons: _polygons,
              hitNotifier: _hitNotifier,
              simplificationTolerance: 1.3,
              useAltRendering: true,
              polygonCulling: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountryPanel() {
    final country = _selectedCountry;

    final expandedHeight =
    (MediaQuery.of(context).size.height * 0.42)
        .clamp(280.0, 360.0)
        .toDouble();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: country == null ? 132 : expandedHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: mapIvory,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: country == null
            ? _buildEmptyPanel()
            : _buildSelectedPanel(country),
      ),
    );
  }

  Widget _buildEmptyPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFD1D5D2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 17),
        const Text(
          'SELECT A COUNTRY',
          style: TextStyle(
            color: mapTeal,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 9),
        const Text(
          '지도에서 국가를 선택해 보세요.',
          style: TextStyle(
            color: mapNavy,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          '국가를 클릭하면 인권협약 현황을 확인할 수 있어.',
          style: TextStyle(
            color: Colors.black54,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedPanel(CountryFeature country) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFD1D5D2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 17),
        const Text(
          'SELECTED COUNTRY',
          style: TextStyle(
            color: mapTeal,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          country.name,
          style: const TextStyle(
            color: mapNavy,
            fontSize: 25,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'ISO Alpha-2: ${country.alpha2}   '
              'ISO Alpha-3: ${country.alpha3}',
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 20),
        const Divider(color: Color(0xFFD9DFDC)),
        const SizedBox(height: 12),
        const Text(
          'HUMAN RIGHTS TREATIES',
          style: TextStyle(
            color: mapTeal,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        _buildTreatyStatusList(),
        const SizedBox(height: 15),
        const Divider(color: Color(0xFFD9DFDC)),
        const SizedBox(height: 12),
        const Text(
          'UN HUMAN RIGHTS REVIEW',
          style: TextStyle(
            color: mapTeal,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        _buildMenuItem(
          Icons.fact_check_outlined,
          '국가별 권고사항',
          '국제 인권기구의 권고 내용',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UhriRecordsPage(
                  countryName: country.name,
                  countryCode: country.alpha2,
                  service: _uhriService,
                  recommendations: true,
                ),
              ),
            );
          },
        ),
        _buildMenuItem(
          Icons.analytics_outlined,
          '이행 및 심의 현황',
          '국가별 인권 심의와 관찰 자료',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UhriRecordsPage(
                  countryName: country.name,
                  countryCode: country.alpha2,
                  service: _uhriService,
                  recommendations: false,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMenuItem(
      IconData icon,
      String title,
      String subtitle, {
        required VoidCallback onTap,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFFE5E9E6),
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: mapTeal,
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: mapNavy,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Colors.black38,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTreatyStatusList() {
    if (_isLoadingTreaties) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: CircularProgressIndicator(color: mapTeal),
        ),
      );
    }

    if (_treaties.isEmpty) {
      return const Text('등록된 조약 정보가 없습니다.');
    }

    return Column(
      children: _treaties.map((treaty) {
        final records = _ratifications
            .where((r) => r.treatyCode == treaty.code)
            .toList();

        final status = records.isEmpty
            ? '비준 데이터 미등록'
            : records.first.status;

        final statusColor = records.isEmpty
            ? Colors.grey
            : Colors.green.shade700;

        final matchingTreaties = treatyList
            .where((item) => item.id == treaty.code)
            .toList();

        if (matchingTreaties.isEmpty) {
          return const SizedBox.shrink();
        }

        final detailTreaty = matchingTreaties.first;

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TreatyDetailPage(
                  treaty: detailTreaty,
                  countryName:
                  _selectedCountry?.name ?? '선택 국가',
                  status: status,
                  ratificationDate: records.isEmpty
                      ? null
                      : records.first.ratificationDate,
                ),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 5),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFE5E9E6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  treaty.abbreviation ?? treaty.code,
                  style: const TextStyle(
                    color: mapTeal,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  treaty.name,
                  style: const TextStyle(
                    color: mapNavy,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 9,
                      color: statusColor,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

