import 'data/treaty_data.dart';
import 'data/app_database.dart';
import 'package:flutter/material.dart';
import 'screens/country_map_page.dart';
import 'screens/treaty_database_page.dart';
import 'screens/global_monitoring_page.dart';
late final AppDatabase appDatabase;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  appDatabase = AppDatabase();

  try {
    await appDatabase.customSelect('SELECT 1').get();
    debugPrint('Drift database connected successfully!');
    await appDatabase.saveTreatyList(treatyList);
    await appDatabase.importRatifications();

    final savedTreaties =
    await appDatabase.select(appDatabase.treaties).get();

    debugPrint('저장된 조약 개수: ${savedTreaties.length}');
  } catch (e) {
    debugPrint('Drift database connection failed: $e');
  }

  runApp(const HumanRightsApp());
}

const navy = Color(0xFF142B3B);
const deepNavy = Color(0xFF0C1D2A);
const ivory = Color(0xFFF7F6F0);
const teal = Color(0xFF83B9AE);
const muted = Color(0xFF78858B);

class HumanRightsApp extends StatelessWidget {
  const HumanRightsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Human Rights Atlas',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: ivory,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final homeKey = GlobalKey();
  final exploreKey = GlobalKey();
  final aboutKey = GlobalKey();

  void scrollTo(GlobalKey key) {
    final target = key.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 700;

          return SingleChildScrollView(
            child: Column(
              children: [
                _header(isMobile),
                _hero(isMobile),
                _stats(),
                _explore(isMobile),
                _about(),
                _footer(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _header(bool isMobile) {
    return Container(
      key: homeKey,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 22 : 65,
        vertical: 24,
      ),
      decoration: const BoxDecoration(
        color: ivory,
        border: Border(
          bottom: BorderSide(color: Color(0xFFE7E5DC)),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.public, color: navy, size: 29),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'HUMAN RIGHTS',
                style: TextStyle(
                  color: navy,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
              Text(
                'ATLAS',
                style: TextStyle(
                  color: muted,
                  fontSize: 10,
                  letterSpacing: 4,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (!isMobile) ...[
            _navItem('HOME', homeKey),
            _navItem('EXPLORE', exploreKey),
            _navItem('ABOUT', aboutKey),
            const SizedBox(width: 24),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 11,
              ),
              decoration: BoxDecoration(
                color: navy,
                borderRadius: BorderRadius.circular(3),
              ),
              child: const Text(
                'EXPLORE ATLAS ↗',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ] else
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: navy),
              onSelected: (value) {
                if (value == 'HOME') scrollTo(homeKey);
                if (value == 'EXPLORE') scrollTo(exploreKey);
                if (value == 'ABOUT') scrollTo(aboutKey);
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'HOME', child: Text('HOME')),
                PopupMenuItem(value: 'EXPLORE', child: Text('EXPLORE')),
                PopupMenuItem(value: 'ABOUT', child: Text('ABOUT')),
              ],
            ),
        ],
      ),
    );
  }

  Widget _navItem(String label, GlobalKey key) {
    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: InkWell(
        onTap: () => scrollTo(key),
        child: Text(
          label,
          style: const TextStyle(
            color: navy,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      ),
    );
  }

  Widget _hero(bool isMobile) {
    return Container(
      width: double.infinity,
      color: navy,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 25 : 85,
        vertical: isMobile ? 65 : 95,
      ),
      child: isMobile
          ? Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroText(true),
          const SizedBox(height: 45),
          _globeVisual(260),
        ],
      )
          : Row(
        children: [
          Expanded(flex: 6, child: _heroText(false)),
          const SizedBox(width: 35),
          Expanded(flex: 5, child: _globeVisual(390)),
        ],
      ),
    );
  }

  Widget _heroText(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 28, height: 2, color: teal),
            const SizedBox(width: 12),
            const Text(
              'GLOBAL HUMAN RIGHTS DATABASE',
              style: TextStyle(
                color: teal,
                fontSize: 10,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Text(
          'HUMAN RIGHTS\nHAVE NO\nBORDERS.',
          style: TextStyle(
            color: Colors.white,
            fontSize: isMobile ? 43 : 67,
            height: 1.08,
            fontWeight: FontWeight.w900,
            letterSpacing: -2,
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Explore international human rights treaties,\n'
              'country commitments and global recommendations.',
          style: TextStyle(
            color: Color(0xFFC5D0D4),
            fontSize: 14,
            height: 1.9,
          ),
        ),
        const SizedBox(height: 38),
        InkWell(
          onTap: () => scrollTo(exploreKey),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 23,
              vertical: 17,
            ),
            decoration: BoxDecoration(
              color: teal,
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'DISCOVER THE ATLAS',
                  style: TextStyle(
                    color: deepNavy,
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(width: 20),
                Icon(Icons.arrow_forward, color: deepNavy, size: 17),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _globeVisual(double size) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size * 0.95,
            height: size * 0.95,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
          ),
          Container(
            width: size * 0.75,
            height: size * 0.75,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
              ),
            ),
          ),
          Container(
            width: size * 0.56,
            height: size * 0.56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF244657),
              border: Border.all(color: teal, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: teal.withValues(alpha: 0.15),
                  blurRadius: 35,
                ),
              ],
            ),
            child: Icon(
              Icons.public,
              color: teal,
              size: size * 0.31,
            ),
          ),
          Positioned(
            top: size * 0.12,
            right: size * 0.13,
            child: _dot(),
          ),
          Positioned(
            bottom: size * 0.18,
            left: size * 0.12,
            child: _dot(),
          ),
          Positioned(
            top: size * 0.45,
            right: size * 0.02,
            child: _dot(),
          ),
          Positioned(
            bottom: size * 0.05,
            right: size * 0.34,
            child: _dot(),
          ),
        ],
      ),
    );
  }

  Widget _dot() {
    return Container(
      width: 9,
      height: 9,
      decoration: const BoxDecoration(
        color: teal,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _stats() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 35,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFECEBE3),
        border: Border(
          bottom: BorderSide(color: Color(0xFFDFDDD3)),
        ),
      ),
      child: const Wrap(
        alignment: WrapAlignment.spaceEvenly,
        runSpacing: 25,
        spacing: 35,
        children: [
          _StatItem(number: '06', label: 'KEY HUMAN RIGHTS FIELDS'),
          _StatItem(number: 'UN', label: 'OFFICIAL DATA SOURCES'),
          _StatItem(number: 'GLOBAL', label: 'COUNTRY EXPLORATION'),
        ],
      ),
    );
  }

  Widget _explore(bool isMobile) {
    return Container(
      key: exploreKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 85,
        vertical: 85,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'EXPLORE THE ATLAS',
            style: TextStyle(
              color: Color(0xFF548F83),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.5,
            ),
          ),
          const SizedBox(height: 17),
          Text(
            'Explore human rights\nthrough a global lens.',
            style: TextStyle(
              color: navy,
              fontSize: isMobile ? 31 : 43,
              height: 1.2,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Discover how international standards connect countries, '
                'treaties and human rights commitments.',
            style: TextStyle(
              color: muted,
              fontSize: 13,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 800 ? 3 : 1;
              final cardWidth =
                  (constraints.maxWidth - (columns - 1) * 18) / columns;

              return Wrap(
                spacing: 18,
                runSpacing: 18,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CountryMapPage(database: appDatabase),
                        ),
                      );
                    },
                    child: _FeatureCard(
                      width: cardWidth,
                      number: '01',
                      icon: Icons.public,
                      title: 'COUNTRY EXPLORER',
                      description:
                      'Explore treaty participation and human rights '
                          'commitments by country.',
                    ),
                  ),
                  InkWell(
  borderRadius: BorderRadius.circular(18),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TreatyDatabasePage(database: appDatabase),
      ),
    );
  },
  child: _FeatureCard(
    width: cardWidth,
    number: '02',
    icon: Icons.menu_book_outlined,
    title: 'TREATY DATABASE',
    description:
        'Discover major international human rights '
        'treaties and their provisions.',
  ),
),
                  InkWell(
  borderRadius: BorderRadius.circular(18),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GlobalMonitoringPage(database: appDatabase),
      ),
    );
  },
  child: _FeatureCard(
    width: cardWidth,
    number: '03',
    icon: Icons.fact_check_outlined,
    title: 'GLOBAL MONITORING',
    description:
        'Explore international recommendations and '
        'human rights monitoring records.',
  ),
),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _about() {
    return Container(
      key: aboutKey,
      width: double.infinity,
      color: deepNavy,
      padding: const EdgeInsets.symmetric(
        horizontal: 35,
        vertical: 65,
      ),
      child: const Column(
        children: [
          Icon(Icons.language, color: teal, size: 34),
          SizedBox(height: 20),
          Text(
            'UNDERSTANDING HUMAN RIGHTS,\nONE COUNTRY AT A TIME.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              height: 1.5,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 18),
          Text(
            'An educational platform for exploring international '
                'human rights standards and commitments.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFB6C5CB),
              fontSize: 12,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer() {
    return Container(
      width: double.infinity,
      color: deepNavy,
      padding: const EdgeInsets.fromLTRB(30, 20, 30, 30),
      child: const Column(
        children: [
          Divider(color: Color(0xFF344957)),
          SizedBox(height: 15),
          Text(
            'HUMAN RIGHTS ATLAS  |  EDUCATIONAL PROJECT',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8FA1A9),
              fontSize: 9,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String number;
  final String label;

  const _StatItem({
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: navy,
            fontSize: 27,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          label,
          style: const TextStyle(
            color: muted,
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final double width;
  final String number;
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.width,
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE7E5DC)),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: const Color(0xFF548F83), size: 27),
              Text(
                number,
                style: const TextStyle(
                  color: Color(0xFFADB5B4),
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 13,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              color: muted,
              fontSize: 12,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 12),
          const Icon(
            Icons.arrow_forward,
            color: navy,
            size: 17,
          ),
        ],
      ),
    );
  }
}

