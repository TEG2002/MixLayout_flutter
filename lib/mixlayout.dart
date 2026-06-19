import 'package:flutter/material.dart';

void main() => runApp(const MixLayoutApp());

// ===== Design tokens: "Night Match" =====
class Pitch {
  static const pitchDark = Color(0xFF0D1F17);
  static const pitchGreen = Color(0xFF1B4332);
  static const pitchGreenLight = Color(0xFF2D6A4F);
  static const gold = Color(0xFFD4AF37);
  static const goldLight = Color(0xFFF0D77B);
  static const cream = Color(0xFFF5F5F0);
  static const ink = Color(0xFF12231C);
  static const flare = Color(0xFFE8543C);
  static const grey = Color(0xFF6B7A72);
}

// ===== Favorites State (global simple store) =====
class FavoritesStore {
  static final Set<String> _favorites = {};
  static bool isFavorite(String team) => _favorites.contains(team);
  static void toggle(String team) {
    if (_favorites.contains(team)) {
      _favorites.remove(team);
    } else {
      _favorites.add(team);
    }
  }

  static List<String> get all => _favorites.toList();
}

// ===== Settings State =====
class AppSettings {
  static bool notifications = true;
  static bool darkMode = false;
  static String language = 'ไทย';
}

class MixLayoutApp extends StatelessWidget {
  const MixLayoutApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'World Cup Results',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Pitch.pitchGreen,
      scaffoldBackgroundColor: Pitch.cream,
      fontFamily: 'Roboto',
    ),
    home: const MixLayoutPage(),
  );
}

// ===== Models =====
class GroupItem {
  final String label;
  final Color color;
  const GroupItem(this.label, this.color);
}

class MatchItem {
  final String group, date, time, home, homeFlag, away, awayFlag;
  final int hs, as_;
  final bool hRed, aRed;
  const MatchItem(
    this.group,
    this.date,
    this.time,
    this.home,
    this.homeFlag,
    this.hs,
    this.away,
    this.awayFlag,
    this.as_, {
    this.hRed = false,
    this.aRed = false,
  });
}

abstract class FeedRow {}

class DateHeaderRow extends FeedRow {
  final String date;
  DateHeaderRow(this.date);
}

class MatchRow extends FeedRow {
  final MatchItem match;
  MatchRow(this.match);
}

// ===== Standing model =====
class StandingItem {
  final String flag, team;
  final int played, win, draw, loss, gf, ga;
  const StandingItem(
    this.flag,
    this.team,
    this.played,
    this.win,
    this.draw,
    this.loss,
    this.gf,
    this.ga,
  );
  int get points => win * 3 + draw;
  int get gd => gf - ga;
}

// ===== Data =====
class WorldCupData {
  static const groups = [
    GroupItem('A', Color(0xFFE53935)),
    GroupItem('B', Color(0xFFFB8C00)),
    GroupItem('C', Color(0xFFC9A227)),
    GroupItem('D', Color(0xFF2D6A4F)),
    GroupItem('E', Color(0xFF1E88E5)),
    GroupItem('F', Color(0xFF8E24AA)),
    GroupItem('G', Color(0xFF00897B)),
    GroupItem('H', Color(0xFF3949AB)),
    GroupItem('I', Color(0xFFD81B60)),
    GroupItem('J', Color(0xFF6D4C41)),
    GroupItem('K', Color(0xFF546E7A)),
    GroupItem('L', Color(0xFF7CB342)),
  ];

  static const allMatches = [
    MatchItem(
      'Group A',
      'Fri, Jun 12',
      '► 2:13',
      'Mexico',
      '🇲🇽',
      2,
      'South Africa',
      '🇿🇦',
      0,
      hRed: true,
      aRed: true,
    ),
    MatchItem(
      'Group A',
      'Fri, Jun 12',
      '► 2:16',
      'South Korea',
      '🇰🇷',
      2,
      'Czechia',
      '🇨🇿',
      1,
    ),
    MatchItem(
      'Group B',
      'Sat, Jun 13',
      '► 2:18',
      'Canada',
      '🇨🇦',
      1,
      'Bosnia and Herzegovina',
      '🇧🇦',
      1,
    ),
    MatchItem(
      'Group D',
      'Sat, Jun 13',
      '► 2:15',
      'USA',
      '🇺🇸',
      4,
      'Paraguay',
      '🇵🇾',
      1,
    ),
    MatchItem(
      'Group B',
      'Sun, Jun 14',
      '► 2:15',
      'Qatar',
      '🇶🇦',
      1,
      'Switzerland',
      '🇨🇭',
      1,
    ),
    MatchItem(
      'Group C',
      'Sun, Jun 14',
      '► 2:15',
      'Brazil',
      '🇧🇷',
      1,
      'Morocco',
      '🇲🇦',
      1,
    ),
    MatchItem(
      'Group C',
      'Sun, Jun 14',
      '► 2:15',
      'Haiti',
      '🇭🇹',
      0,
      'Scotland',
      '🏴',
      1,
    ),
    MatchItem(
      'Group D',
      'Sun, Jun 14',
      '► 2:15',
      'Australia',
      '🇦🇺',
      2,
      'Türkiye',
      '🇹🇷',
      0,
    ),
    MatchItem(
      'Group E',
      'Mon, Jun 15',
      '► 2:15',
      'Germany',
      '🇩🇪',
      7,
      'Curaçao',
      '🇨🇼',
      1,
    ),
    MatchItem(
      'Group F',
      'Mon, Jun 15',
      '► 2:15',
      'Netherlands',
      '🇳🇱',
      2,
      'Japan',
      '🇯🇵',
      2,
    ),
    MatchItem(
      'Group E',
      'Mon, Jun 15',
      '► 2:15',
      'Ivory Coast',
      '🇨🇮',
      1,
      'Ecuador',
      '🇪🇨',
      0,
    ),
    MatchItem(
      'Group F',
      'Mon, Jun 15',
      '► 2:15',
      'Sweden',
      '🇸🇪',
      5,
      'Tunisia',
      '🇹🇳',
      1,
    ),
    MatchItem(
      'Group H',
      'Mon, Jun 15',
      '► 2:14',
      'Spain',
      '🇪🇸',
      0,
      'Cabo Verde',
      '🇨🇻',
      0,
    ),
    MatchItem(
      'Group G',
      'Tue, Jun 16',
      '► 2:14',
      'Belgium',
      '🇧🇪',
      1,
      'Egypt',
      '🇪🇬',
      1,
    ),
    MatchItem(
      'Group H',
      'Tue, Jun 16',
      '► 2:14',
      'Saudi Arabia',
      '🇸🇦',
      1,
      'Uruguay',
      '🇺🇾',
      1,
    ),
    MatchItem(
      'Group G',
      'Tue, Jun 16',
      '► 2:14',
      'Iran',
      '🇮🇷',
      2,
      'New Zealand',
      '🇳🇿',
      2,
    ),
    MatchItem(
      'Group I',
      'Wed, Jun 17',
      '► 2:14',
      'France',
      '🇫🇷',
      3,
      'Senegal',
      '🇸🇳',
      1,
    ),
    MatchItem(
      'Group I',
      'Wed, Jun 17',
      '► 2:14',
      'Iraq',
      '🇮🇶',
      1,
      'Norway',
      '🇳🇴',
      4,
    ),
    MatchItem(
      'Group J',
      'Wed, Jun 17',
      '► 2:14',
      'Argentina',
      '🇦🇷',
      3,
      'Algeria',
      '🇩🇿',
      0,
    ),
    MatchItem(
      'Group J',
      'Wed, Jun 17',
      '► 2:14',
      'Austria',
      '🇦🇹',
      3,
      'Jordan',
      '🇯🇴',
      1,
    ),
    MatchItem(
      'Group K',
      'Yesterday',
      '► 2:14',
      'Portugal',
      '🇵🇹',
      1,
      'DR Congo',
      '🇨🇩',
      1,
    ),
    MatchItem(
      'Group L',
      'Yesterday',
      '► 2:14',
      'England',
      '🏴',
      4,
      'Croatia',
      '🇭🇷',
      2,
    ),
    MatchItem(
      'Group L',
      'Yesterday',
      '► 2:14',
      'Ghana',
      '🇬🇭',
      1,
      'Panama',
      '🇵🇦',
      0,
    ),
    MatchItem(
      'Group K',
      'Yesterday',
      '► 2:14',
      'Uzbekistan',
      '🇺🇿',
      1,
      'Colombia',
      '🇨🇴',
      3,
    ),
    MatchItem(
      'Group A',
      'Yesterday',
      '► 2:14',
      'Czechia',
      '🇨🇿',
      1,
      'South Africa',
      '🇿🇦',
      1,
    ),
    MatchItem(
      'Group B',
      'Today',
      '► 2:14',
      'Switzerland',
      '🇨🇭',
      4,
      'Bosnia and Herzegovina',
      '🇧🇦',
      1,
      aRed: true,
    ),
    MatchItem(
      'Group B',
      'Today',
      '► 2:14',
      'Canada',
      '🇨🇦',
      6,
      'Qatar',
      '🇶🇦',
      0,
      aRed: true,
    ),
    MatchItem(
      'Group A',
      'Today',
      '',
      'Mexico',
      '🇲🇽',
      1,
      'South Korea',
      '🇰🇷',
      0,
    ),
  ];

  // ตารางคะแนน Group A ตัวอย่าง
  static const standingsGroupA = [
    StandingItem('🇲🇽', 'Mexico', 3, 2, 0, 1, 5, 2),
    StandingItem('🇰🇷', 'South Korea', 3, 2, 0, 1, 4, 3),
    StandingItem('🇨🇿', 'Czechia', 3, 1, 1, 1, 3, 4),
    StandingItem('🇿🇦', 'South Africa', 3, 0, 1, 2, 1, 4),
  ];

  static const standingsGroupB = [
    StandingItem('🇨🇦', 'Canada', 2, 1, 1, 0, 7, 2),
    StandingItem('🇨🇭', 'Switzerland', 2, 1, 1, 0, 5, 2),
    StandingItem('🇧🇦', 'Bosnia and Herzegovina', 2, 0, 1, 1, 2, 5),
    StandingItem('🇶🇦', 'Qatar', 2, 0, 1, 1, 1, 6),
  ];

  static List<FeedRow> buildFeedRows(List<MatchItem> matches) {
    final rows = <FeedRow>[];
    String? lastDate;
    for (final m in matches) {
      if (m.date != lastDate) {
        rows.add(DateHeaderRow(m.date));
        lastDate = m.date;
      }
      rows.add(MatchRow(m));
    }
    return rows;
  }

  static List<MatchItem> matchesForGroup(String label) =>
      allMatches.where((m) => m.group == 'Group $label').toList();
}

// ===== หน้าแรก (StatefulWidget เพื่อให้ GlobalKey คงที่) =====
class MixLayoutPage extends StatefulWidget {
  const MixLayoutPage({super.key});
  @override
  State<MixLayoutPage> createState() => _MixLayoutPageState();
}

class _MixLayoutPageState extends State<MixLayoutPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final rows = WorldCupData.buildFeedRows(WorldCupData.allMatches);
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Pitch.cream,
      drawer: AppDrawer(scaffoldKey: _scaffoldKey),
      body: CustomScrollView(
        slivers: [
          StadiumAppBar(scaffoldKey: _scaffoldKey),
          const SliverToBoxAdapter(
            child: SectionTitle('สายแข่งขัน', Icons.shield_moon_rounded),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => GroupCard(
                  item: WorldCupData.groups[i],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          GroupDetailPage(group: WorldCupData.groups[i]),
                    ),
                  ),
                ),
                childCount: WorldCupData.groups.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SectionTitle('ผลการแข่งขัน', Icons.sports_soccer_rounded),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => rows[i] is DateHeaderRow
                    ? DateHeader((rows[i] as DateHeaderRow).date)
                    : MatchCard(
                        (rows[i] as MatchRow).match,
                        onFavoriteChanged: () => setState(() {}),
                      ),
                childCount: rows.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== AppBar =====
class StadiumAppBar extends StatelessWidget {
  final GlobalKey<ScaffoldState>? scaffoldKey;
  const StadiumAppBar({super.key, this.scaffoldKey});

  @override
  Widget build(BuildContext context) => SliverAppBar(
    pinned: true,
    expandedHeight: 132,
    backgroundColor: Pitch.pitchDark,
    elevation: 0,
    automaticallyImplyLeading: false,
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 8),
        child: IconButton(
          onPressed: () => scaffoldKey?.currentState?.openDrawer(),
          icon: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _HamLine(width: 22),
              const SizedBox(height: 4),
              _HamLine(width: 16),
              const SizedBox(height: 4),
              _HamLine(width: 22),
            ],
          ),
          tooltip: 'เมนู',
        ),
      ),
    ],
    flexibleSpace: FlexibleSpaceBar(
      background: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Pitch.pitchDark, Pitch.pitchGreen],
              ),
            ),
          ),
          CustomPaint(painter: _PitchLinesPainter()),
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Pitch.gold.withOpacity(0.20),
                    Pitch.gold.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Pitch.gold,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'FIFA 2026',
                          style: TextStyle(
                            color: Pitch.pitchDark,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.sports_soccer,
                        color: Pitch.cream,
                        size: 16,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'WORLD CUP',
                    style: TextStyle(
                      color: Pitch.cream,
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      letterSpacing: 3,
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _HamLine extends StatelessWidget {
  final double width;
  const _HamLine({required this.width});
  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: 2.5,
    decoration: BoxDecoration(
      color: Pitch.cream,
      borderRadius: BorderRadius.circular(2),
    ),
  );
}

class _PitchLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Pitch.cream.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final midX = size.width * 0.62;
    canvas.drawLine(Offset(midX, 0), Offset(midX, size.height), paint);
    canvas.drawCircle(Offset(midX, size.height * 0.5), 34, paint);
    canvas.drawCircle(
      Offset(midX, size.height * 0.5),
      2.2,
      paint..style = PaintingStyle.fill,
    );
    paint.style = PaintingStyle.stroke;
    canvas.drawRect(
      Rect.fromLTWH(
        size.width - 70,
        size.height * 0.18,
        70,
        size.height * 0.64,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ===== Drawer =====
class AppDrawer extends StatelessWidget {
  final GlobalKey<ScaffoldState>? scaffoldKey;
  const AppDrawer({super.key, this.scaffoldKey});

  void _navigate(BuildContext context, Widget page) {
    Navigator.pop(context);
    Future.delayed(const Duration(milliseconds: 250), () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 285,
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Pitch.pitchDark, Color(0xFF0A2E1F)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Pitch.gold,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'FIFA 2026',
                        style: TextStyle(
                          color: Pitch.pitchDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'WORLD\nCUP',
                      style: TextStyle(
                        color: Pitch.cream,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'USA • Canada • Mexico',
                      style: TextStyle(
                        color: Pitch.cream.withOpacity(0.45),
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              Divider(
                color: Pitch.gold.withOpacity(0.25),
                thickness: 1,
                indent: 20,
                endIndent: 20,
              ),
              const SizedBox(height: 4),

              // ── เมนูหลัก ──
              _DrawerItem(
                icon: Icons.sports_soccer_rounded,
                label: 'ผลการแข่งขัน',
                onTap: () => Navigator.pop(context), // กลับหน้าแรก
              ),
              _DrawerItem(
                icon: Icons.shield_moon_rounded,
                label: 'สายการแข่งขัน',
                onTap: () => _navigate(context, const GroupsPage()),
              ),
              _DrawerItem(
                icon: Icons.emoji_events_rounded,
                label: 'ตารางคะแนน',
                onTap: () => _navigate(context, const StandingsPage()),
              ),
              _DrawerItem(
                icon: Icons.calendar_month_rounded,
                label: 'ตารางการแข่งขัน',
                onTap: () => _navigate(context, const SchedulePage()),
              ),
              _DrawerItem(
                icon: Icons.favorite_rounded,
                label: 'ทีมโปรด',
                onTap: () => _navigate(context, const FavoritesPage()),
              ),

              const Spacer(),

              Divider(
                color: Pitch.gold.withOpacity(0.20),
                thickness: 1,
                indent: 20,
                endIndent: 20,
              ),
              _DrawerItem(
                icon: Icons.settings_rounded,
                label: 'ตั้งค่า',
                onTap: () => _navigate(context, const SettingsPage()),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: Pitch.gold.withOpacity(0.10),
        highlightColor: Pitch.gold.withOpacity(0.06),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Pitch.gold.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Pitch.gold, size: 20),
              ),
              const SizedBox(width: 14),
              Text(
                label,
                style: const TextStyle(
                  color: Pitch.cream,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right_rounded,
                color: Pitch.cream.withOpacity(0.30),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== หน้า: สายการแข่งขัน (Groups Overview) =====
class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Pitch.cream,
      appBar: _darkAppBar('สายการแข่งขัน', Icons.shield_moon_rounded),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.6,
        ),
        itemCount: WorldCupData.groups.length,
        itemBuilder: (context, i) {
          final g = WorldCupData.groups[i];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => GroupDetailPage(group: g)),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [g.color.withOpacity(0.85), Pitch.pitchDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: g.color.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'GROUP ${g.label}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${WorldCupData.matchesForGroup(g.label).length} นัด',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 13,
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white54,
                          size: 14,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ===== หน้า: ตารางคะแนน =====
class StandingsPage extends StatelessWidget {
  const StandingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Pitch.cream,
      appBar: _darkAppBar('ตารางคะแนน', Icons.emoji_events_rounded),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StandingGroup(
            label: 'A',
            color: const Color(0xFFE53935),
            standings: WorldCupData.standingsGroupA,
          ),
          const SizedBox(height: 16),
          _StandingGroup(
            label: 'B',
            color: const Color(0xFFFB8C00),
            standings: WorldCupData.standingsGroupB,
          ),
          const SizedBox(height: 16),
          // placeholder สาย C-L
          ...List.generate(10, (i) {
            final g = WorldCupData.groups[i + 2];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: g.color.withOpacity(0.25)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: g.color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${g.label}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'GROUP ${g.label} — ยังไม่มีข้อมูล',
                      style: TextStyle(color: Pitch.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _StandingGroup extends StatelessWidget {
  final String label;
  final Color color;
  final List<StandingItem> standings;
  const _StandingGroup({
    required this.label,
    required this.color,
    required this.standings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [color, Pitch.pitchDark]),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'GROUP $label',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    letterSpacing: 1.5,
                  ),
                ),
                const Spacer(),
                ..._headerCell('W'),
                ..._headerCell('D'),
                ..._headerCell('L'),
                ..._headerCell('GD'),
                ..._headerCell('PTS'),
              ],
            ),
          ),
          // rows
          ...standings.asMap().entries.map((e) {
            final idx = e.key;
            final s = e.value;
            final isPromo = idx < 2;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isPromo ? color.withOpacity(0.04) : Colors.transparent,
                border: Border(
                  bottom: BorderSide(color: Colors.grey.withOpacity(0.08)),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: isPromo ? color : Colors.grey.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${idx + 1}',
                        style: TextStyle(
                          color: isPromo ? Colors.white : Pitch.grey,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(s.flag, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      s.team,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isPromo ? FontWeight.w700 : FontWeight.w500,
                        color: Pitch.ink,
                      ),
                    ),
                  ),
                  _dataCell('${s.win}'),
                  _dataCell('${s.draw}'),
                  _dataCell('${s.loss}'),
                  _dataCell('${s.gd > 0 ? '+' : ''}${s.gd}'),
                  _dataCell(
                    '${s.points}',
                    bold: true,
                    color: isPromo ? color : null,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  List<Widget> _headerCell(String t) => [
    SizedBox(
      width: 32,
      child: Text(
        t,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white.withOpacity(0.7),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  ];

  Widget _dataCell(String t, {bool bold = false, Color? color}) => SizedBox(
    width: 32,
    child: Text(
      t,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 13,
        fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        color: color ?? Pitch.ink,
      ),
    ),
  );
}

// ===== หน้า: ตารางการแข่งขัน =====
class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = WorldCupData.buildFeedRows(WorldCupData.allMatches);
    return Scaffold(
      backgroundColor: Pitch.cream,
      appBar: _darkAppBar('ตารางการแข่งขัน', Icons.calendar_month_rounded),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: rows.length,
        itemBuilder: (context, i) => rows[i] is DateHeaderRow
            ? DateHeader((rows[i] as DateHeaderRow).date)
            : MatchCard((rows[i] as MatchRow).match),
      ),
    );
  }
}

// ===== หน้า: ทีมโปรด =====
class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});
  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // รายชื่อทีมทั้งหมดจากข้อมูล
  late final List<_TeamEntry> _teams;

  @override
  void initState() {
    super.initState();
    final seen = <String>{};
    final list = <_TeamEntry>[];
    for (final m in WorldCupData.allMatches) {
      if (seen.add(m.home)) list.add(_TeamEntry(m.homeFlag, m.home, m.group));
      if (seen.add(m.away)) list.add(_TeamEntry(m.awayFlag, m.away, m.group));
    }
    list.sort((a, b) => a.name.compareTo(b.name));
    _teams = list;
  }

  @override
  Widget build(BuildContext context) {
    final favs = _teams
        .where((t) => FavoritesStore.isFavorite(t.name))
        .toList();
    final others = _teams
        .where((t) => !FavoritesStore.isFavorite(t.name))
        .toList();

    return Scaffold(
      backgroundColor: Pitch.cream,
      appBar: _darkAppBar('ทีมโปรด', Icons.favorite_rounded),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (favs.isNotEmpty) ...[
            _sectionLabel('⭐  ทีมที่เลือกไว้'),
            ...favs.map(
              (t) => _TeamTile(entry: t, onToggle: () => setState(() {})),
            ),
            const SizedBox(height: 16),
          ],
          _sectionLabel('ทีมทั้งหมด'),
          ...others.map(
            (t) => _TeamTile(entry: t, onToggle: () => setState(() {})),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String txt) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 4),
    child: Text(
      txt,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: Pitch.grey,
        letterSpacing: 0.5,
      ),
    ),
  );
}

class _TeamEntry {
  final String flag, name, group;
  _TeamEntry(this.flag, this.name, this.group);
}

class _TeamTile extends StatelessWidget {
  final _TeamEntry entry;
  final VoidCallback onToggle;
  const _TeamTile({required this.entry, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final isFav = FavoritesStore.isFavorite(entry.name);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isFav
            ? Border.all(color: Pitch.flare.withOpacity(0.5), width: 1.5)
            : Border.all(color: Colors.transparent),
        boxShadow: [
          BoxShadow(
            color: Pitch.pitchDark.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Text(entry.flag, style: const TextStyle(fontSize: 28)),
        title: Text(
          entry.name,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isFav ? FontWeight.w700 : FontWeight.w500,
            color: Pitch.ink,
          ),
        ),
        subtitle: Text(
          entry.group,
          style: TextStyle(fontSize: 12, color: Pitch.grey),
        ),
        trailing: IconButton(
          icon: Icon(
            isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: isFav ? Pitch.flare : Pitch.grey,
            size: 24,
          ),
          onPressed: () {
            FavoritesStore.toggle(entry.name);
            onToggle();
          },
        ),
      ),
    );
  }
}

// ===== หน้า: ตั้งค่า =====
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Pitch.cream,
      appBar: _darkAppBar('ตั้งค่า', Icons.settings_rounded),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SettingsSection(
            label: '🔔  การแจ้งเตือน',
            children: [
              _ToggleTile(
                icon: Icons.notifications_active_rounded,
                title: 'แจ้งเตือนผลการแข่งขัน',
                subtitle: 'รับการแจ้งเตือนเมื่อจบนัด',
                value: AppSettings.notifications,
                onChanged: (v) => setState(() => AppSettings.notifications = v),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsSection(
            label: '🎨  การแสดงผล',
            children: [
              _ToggleTile(
                icon: Icons.dark_mode_rounded,
                title: 'โหมดมืด',
                subtitle: 'เปลี่ยนธีมเป็น Dark Mode',
                value: AppSettings.darkMode,
                onChanged: (v) => setState(() => AppSettings.darkMode = v),
              ),
              _PickerTile(
                icon: Icons.language_rounded,
                title: 'ภาษา',
                value: AppSettings.language,
                options: const ['ไทย', 'English'],
                onChanged: (v) => setState(() => AppSettings.language = v),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsSection(
            label: '⚽  เกี่ยวกับแอป',
            children: [
              _InfoTile(
                icon: Icons.info_outline_rounded,
                title: 'เวอร์ชัน',
                value: '1.0.0',
              ),
              _InfoTile(
                icon: Icons.sports_soccer_rounded,
                title: 'ข้อมูลจาก',
                value: 'FIFA Official',
              ),
              _InfoTile(
                icon: Icons.code_rounded,
                title: 'พัฒนาโดย',
                value: 'World Cup App',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsSection(
            label: '🗂️  ข้อมูล',
            children: [
              _ActionTile(
                icon: Icons.favorite_rounded,
                title: 'ล้างทีมโปรด',
                subtitle: 'ลบรายการโปรดทั้งหมด',
                color: Pitch.flare,
                onTap: () {
                  FavoritesStore.all.toList().forEach(FavoritesStore.toggle);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ล้างทีมโปรดเรียบร้อย')),
                  );
                  setState(() {});
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String label;
  final List<Widget> children;
  const _SettingsSection({required this.label, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 4),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Pitch.grey,
              letterSpacing: 0.4,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Pitch.pitchDark.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ToggleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    leading: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Pitch.pitchGreen.withOpacity(0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: Pitch.pitchGreen, size: 20),
    ),
    title: Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Pitch.ink,
      ),
    ),
    subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: Pitch.grey)),
    trailing: Switch(
      value: value,
      onChanged: onChanged,
      activeColor: Pitch.pitchGreen,
    ),
  );
}

class _PickerTile extends StatelessWidget {
  final IconData icon;
  final String title, value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const _PickerTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    leading: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Pitch.pitchGreen.withOpacity(0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: Pitch.pitchGreen, size: 20),
    ),
    title: Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Pitch.ink,
      ),
    ),
    trailing: DropdownButton<String>(
      value: value,
      underline: const SizedBox(),
      items: options
          .map((o) => DropdownMenuItem(value: o, child: Text(o)))
          .toList(),
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    ),
  );
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title, value;
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    leading: Icon(icon, color: Pitch.grey, size: 22),
    title: Text(title, style: const TextStyle(fontSize: 14, color: Pitch.ink)),
    trailing: Text(value, style: TextStyle(fontSize: 13, color: Pitch.grey)),
  );
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final VoidCallback onTap;
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    leading: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: color, size: 20),
    ),
    title: Text(
      title,
      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: color),
    ),
    subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: Pitch.grey)),
    onTap: onTap,
  );
}

// ===== หน้ารายละเอียดของแต่ละสาย =====
class GroupDetailPage extends StatelessWidget {
  final GroupItem group;
  const GroupDetailPage({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final rows = WorldCupData.buildFeedRows(
      WorldCupData.matchesForGroup(group.label),
    );
    return Scaffold(
      backgroundColor: Pitch.cream,
      appBar: AppBar(
        title: Text(
          'GROUP ${group.label}',
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 19,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Pitch.pitchDark,
        foregroundColor: Pitch.cream,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Pitch.pitchDark, group.color.withOpacity(0.85)],
            ),
          ),
        ),
      ),
      body: rows.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.sports_soccer,
                    size: 48,
                    color: Pitch.grey.withOpacity(0.4),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'ยังไม่มีผลการแข่งขันในสายนี้',
                    style: TextStyle(fontSize: 16, color: Pitch.grey),
                  ),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: rows
                  .map(
                    (r) => r is DateHeaderRow
                        ? DateHeader(r.date, color: group.color)
                        : MatchCard((r as MatchRow).match),
                  )
                  .toList(),
            ),
    );
  }
}

// ===== Shared AppBar builder =====
PreferredSizeWidget _darkAppBar(String title, IconData icon) => AppBar(
  title: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 18, color: Pitch.gold),
      const SizedBox(width: 8),
      Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 18,
          letterSpacing: 1,
        ),
      ),
    ],
  ),
  centerTitle: true,
  elevation: 0,
  backgroundColor: Pitch.pitchDark,
  foregroundColor: Pitch.cream,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Pitch.pitchDark, Pitch.pitchGreen],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ),
);

// ===== Widgets ย่อย =====
class SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const SectionTitle(this.title, this.icon, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Pitch.pitchGreen.withOpacity(0.10),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: Pitch.pitchGreen),
        ),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.1,
            color: Pitch.ink,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(height: 2, color: Pitch.gold.withOpacity(0.5)),
        ),
      ],
    ),
  );
}

class GroupCard extends StatelessWidget {
  final GroupItem item;
  final VoidCallback onTap;
  const GroupCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Pitch.gold.withOpacity(0.35), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: item.color.withOpacity(0.20),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipPath(
              clipper: _ShieldClipper(),
              child: Container(
                width: 32,
                height: 36,
                color: item.color,
                child: Center(
                  child: Text(
                    item.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'GROUP',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
                color: Pitch.grey,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ShieldClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width, h = size.height;
    return Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.62)
      ..quadraticBezierTo(w, h * 0.95, w * 0.5, h)
      ..quadraticBezierTo(0, h * 0.95, 0, h * 0.62)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class DateHeader extends StatelessWidget {
  final String date;
  final Color color;
  const DateHeader(this.date, {super.key, this.color = Pitch.pitchGreen});

  bool get _isLive => date == 'Today';

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 18, bottom: 8),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _isLive ? Pitch.flare : color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_isLive)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              Text(
                _isLive ? 'LIVE TODAY' : date.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 1.4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.4), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class MatchCard extends StatefulWidget {
  final MatchItem match;
  final VoidCallback? onFavoriteChanged;
  const MatchCard(this.match, {super.key, this.onFavoriteChanged});

  @override
  State<MatchCard> createState() => _MatchCardState();
}

class _MatchCardState extends State<MatchCard> {
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Pitch.pitchDark.withOpacity(0.08),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Pitch.pitchGreen, Pitch.pitchDark],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.sports_soccer,
                      size: 13,
                      color: Pitch.gold,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.match.group.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                        color: Pitch.cream,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${widget.match.date}${widget.match.time.isNotEmpty ? '  ${widget.match.time}' : ''}',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Pitch.cream.withOpacity(0.65),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Pitch.gold,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'FT',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Pitch.pitchDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
          child: Column(
            children: [
              _TeamRowWithFav(
                flag: widget.match.homeFlag,
                name: widget.match.home,
                score: widget.match.hs,
                redCard: widget.match.hRed,
                winner: widget.match.hs > widget.match.as_,
                onFavToggle: () => setState(() {
                  FavoritesStore.toggle(widget.match.home);
                  widget.onFavoriteChanged?.call();
                }),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Pitch.gold.withOpacity(0.35),
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        Icons.sports_soccer,
                        size: 11,
                        color: Pitch.grey.withOpacity(0.5),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Pitch.gold.withOpacity(0.35),
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
              _TeamRowWithFav(
                flag: widget.match.awayFlag,
                name: widget.match.away,
                score: widget.match.as_,
                redCard: widget.match.aRed,
                winner: widget.match.as_ > widget.match.hs,
                onFavToggle: () => setState(() {
                  FavoritesStore.toggle(widget.match.away);
                  widget.onFavoriteChanged?.call();
                }),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _TeamRowWithFav extends StatelessWidget {
  final String flag, name;
  final int score;
  final bool redCard, winner;
  final VoidCallback onFavToggle;
  const _TeamRowWithFav({
    required this.flag,
    required this.name,
    required this.score,
    required this.redCard,
    required this.winner,
    required this.onFavToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isFav = FavoritesStore.isFavorite(name);
    return Row(
      children: [
        Text(flag, style: const TextStyle(fontSize: 23)),
        const SizedBox(width: 10),
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: winner ? FontWeight.w800 : FontWeight.w500,
                    color: Pitch.ink,
                  ),
                ),
              ),
              if (redCard) ...[
                const SizedBox(width: 6),
                Container(
                  width: 11,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Pitch.flare,
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [
                      BoxShadow(
                        color: Pitch.flare.withOpacity(0.4),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ],
              if (winner) ...[
                const SizedBox(width: 6),
                const Icon(
                  Icons.emoji_events_rounded,
                  size: 15,
                  color: Pitch.gold,
                ),
              ],
            ],
          ),
        ),
        // ปุ่มหัวใจ
        GestureDetector(
          onTap: onFavToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Icon(
              isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              size: 18,
              color: isFav ? Pitch.flare : Pitch.grey.withOpacity(0.4),
            ),
          ),
        ),
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: winner
                ? Pitch.pitchGreen.withOpacity(0.10)
                : Colors.grey.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '$score',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: winner ? Pitch.pitchGreen : Pitch.grey,
            ),
          ),
        ),
      ],
    );
  }
}
