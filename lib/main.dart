import 'package:flutter/material.dart';

void main() {
  runApp(const RidgelineApp());
}

const _ink = Color(0xFF1F3029);
const _forest = Color(0xFF263F35);
const _moss = Color(0xFF647866);
const _orange = Color(0xFFD8794C);
const _paper = Color(0xFFF7F5EF);
const _line = Color(0xFFE7E5DC);

class RidgelineApp extends StatelessWidget {
  const RidgelineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ridgeline — Altitude Gear Guide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _forest,
          primary: _forest,
          surface: _paper,
        ),
        fontFamily: 'Arial',
      ),
      home: const GearGuidePage(),
    );
  }
}

class GearGuidePage extends StatefulWidget {
  const GearGuidePage({super.key});

  @override
  State<GearGuidePage> createState() => _GearGuidePageState();
}

class _GearGuidePageState extends State<GearGuidePage> {
  final _guideKey = GlobalKey();
  double _altitude = 3200;

  _AltitudeZone get _zone => _zoneFor(_altitude);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final wide = screenWidth > 800;
    final compact = screenWidth < 380;
    return Scaffold(
      body: SelectionArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildNav(wide, compact)),
            SliverToBoxAdapter(child: _buildHero(wide)),
            SliverToBoxAdapter(
              child: Container(
                key: _guideKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: wide ? 76 : 22,
                    vertical: wide ? 72 : 48,
                  ),
                  child: _buildGuide(wide),
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildFooter(wide)),
          ],
        ),
      ),
    );
  }

  Widget _buildNav(bool wide, bool compact) {
    return Container(
      color: _paper,
      padding: EdgeInsets.symmetric(horizontal: wide ? 76 : 22, vertical: 20),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _forest,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(Icons.terrain_rounded, color: _paper, size: 22),
          ),
          const SizedBox(width: 11),
          const Text(
            'RIDGELINE',
            style: TextStyle(
              color: _ink,
              fontSize: 15,
              fontWeight: FontWeight.w800,
              letterSpacing: 2.2,
            ),
          ),
          const Spacer(),
          if (wide) ...[
            TextButton(
              onPressed: _scrollToGuide,
              child: const Text('THE GUIDE'),
            ),
            const SizedBox(width: 14),
            TextButton(
              onPressed: _scrollToGuide,
              child: const Text('FIELD NOTES'),
            ),
            const SizedBox(width: 20),
          ],
          if (compact)
            IconButton(
              tooltip: 'Find your kit',
              onPressed: _scrollToGuide,
              icon: const Icon(Icons.arrow_downward_rounded),
              color: _forest,
            )
          else
            OutlinedButton.icon(
              onPressed: _scrollToGuide,
              icon: const Icon(Icons.arrow_downward_rounded, size: 16),
              label: const Text('FIND YOUR KIT'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _forest,
                side: const BorderSide(color: _line),
                textStyle: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHero(bool wide) {
    return Container(
      color: _forest,
      constraints: const BoxConstraints(minHeight: 470),
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: _MountainPainter()),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                wide ? 76 : 24,
                wide ? 72 : 54,
                wide ? 76 : 24,
                48,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1300),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE6A27D),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 9),
                        const Text(
                          'A FIELD GUIDE FOR THE WAY UP',
                          style: TextStyle(
                            color: Color(0xFFD3D8CC),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 27),
                    SizedBox(
                      width: wide ? 540 : null,
                      child: Text(
                        'The higher\nyou go, the\nmore it matters.',
                        style: TextStyle(
                          color: const Color(0xFFF4F1E8),
                          fontSize: wide ? 66 : 48,
                          height: 0.99,
                          fontWeight: FontWeight.w700,
                          letterSpacing: wide ? -2.7 : -1.7,
                        ),
                      ),
                    ),
                    const SizedBox(height: 23),
                    SizedBox(
                      width: wide ? 390 : null,
                      child: const Text(
                        'A practical gear guide for changing conditions, thinner air, and the miles between here and the summit.',
                        style: TextStyle(
                          color: Color(0xFFD1D8CE),
                          fontSize: 15,
                          height: 1.65,
                        ),
                      ),
                    ),
                    const SizedBox(height: 34),
                    FilledButton.icon(
                      onPressed: _scrollToGuide,
                      icon: const Icon(Icons.north_east_rounded, size: 17),
                      label: const Text('BUILD YOUR ALTITUDE KIT'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFE7A27B),
                        foregroundColor: _ink,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 21,
                          vertical: 20,
                        ),
                        textStyle: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (wide)
              const Positioned(
                right: 76,
                bottom: 42,
                child: Text(
                  '47° 29′ 58″ N   /   12° 02′ 41″ E',
                  style: TextStyle(
                    color: Color(0x99E4E6DD),
                    fontSize: 9,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuide(bool wide) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1160),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionEyebrow('01  /  YOUR ELEVATION'),
            const SizedBox(height: 13),
            Text(
              'Pack for the altitude.',
              style: TextStyle(
                color: _ink,
                fontSize: wide ? 38 : 30,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.2,
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Choose your highest point. We’ll show you what changes as you climb.',
              style: TextStyle(color: _moss, fontSize: 14, height: 1.55),
            ),
            const SizedBox(height: 30),
            _buildAltitudePicker(wide),
            const SizedBox(height: 43),
            _sectionEyebrow('02  /  THE KIT'),
            const SizedBox(height: 13),
            _buildGearHeader(wide),
            const SizedBox(height: 22),
            _buildGearContent(wide),
            const SizedBox(height: 30),
            _buildSafetyNote(),
          ],
        ),
      ),
    );
  }

  Widget _buildAltitudePicker(bool wide) {
    final zone = _zone;
    return Container(
      padding: EdgeInsets.all(wide ? 29 : 19),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _line),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'YOUR HIGH POINT',
                      style: TextStyle(
                        color: _moss,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          _formatAltitude(_altitude.round()),
                          style: TextStyle(
                            color: _ink,
                            fontSize: wide ? 42 : 34,
                            height: 1,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1.8,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'METERS',
                          style: TextStyle(
                            color: _moss,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F0E7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  zone.name.toUpperCase(),
                  style: const TextStyle(
                    color: _forest,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Slider(
            value: _altitude,
            min: 0,
            max: 8000,
            divisions: 32,
            label: '${_altitude.round()} m',
            activeColor: _forest,
            inactiveColor: const Color(0xFFEAE8E0),
            onChanged: (value) => setState(() => _altitude = value),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _ScaleLabel('0 m'),
                _ScaleLabel('2,500 m'),
                _ScaleLabel('5,000 m'),
                _ScaleLabel('8,000 m'),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              _quickAltitude('TREELINE', 2500),
              _quickAltitude('ALPINE', 4000),
              _quickAltitude('HIGH CAMP', 6000),
              _quickAltitude('SUMMIT', 8000),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickAltitude(String label, double altitude) {
    final selected = _altitude.round() == altitude.round();
    return OutlinedButton(
      onPressed: () => setState(() => _altitude = altitude),
      style: OutlinedButton.styleFrom(
        foregroundColor: selected ? Colors.white : _forest,
        backgroundColor: selected ? _forest : Colors.white,
        side: BorderSide(color: selected ? _forest : _line),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        textStyle: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
        ),
      ),
      child: Text(label),
    );
  }

  Widget _buildGearHeader(bool wide) {
    final zone = _zone;
    return wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  zone.title,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Text(
                zone.range,
                style: const TextStyle(
                  color: _moss,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                zone.title,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                zone.range,
                style: const TextStyle(
                  color: _moss,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
  }

  Widget _buildGearContent(bool wide) {
    final zone = _zone;
    final columns = wide ? 2 : 1;
    final items = <_GearItem>[
      ..._baseGear,
      ...zone.additionalGear,
    ];
    final rows = <Widget>[];
    for (var index = 0; index < items.length; index += columns) {
      final rowItems = items.skip(index).take(columns).toList();
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var column = 0; column < columns; column++) ...[
              if (column > 0) const SizedBox(width: 14),
              Expanded(
                child: column < rowItems.length
                    ? _gearCard(rowItems[column])
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      );
      if (index + columns < items.length) rows.add(const SizedBox(height: 12));
    }
    return Column(children: rows);
  }

  Widget _gearCard(_GearItem item) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F0E7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: _forest, size: 20),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (item.altitudeSpecific)
                      const Text(
                        'ADD',
                        style: TextStyle(
                          color: _orange,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  item.details,
                  style: const TextStyle(
                    color: _moss,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyNote() {
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0E9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded, color: _forest, size: 19),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Conditions change quickly. This list is a starting point, not a substitute for route research, a weather check, acclimatization, or guidance from a qualified local leader. Choose equipment for your route, season, and experience.',
              style: TextStyle(color: _forest, fontSize: 11, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionEyebrow(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: _orange,
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildFooter(bool wide) {
    return Container(
      color: _forest,
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 76 : 22,
        vertical: 25,
      ),
      child: Row(
        children: [
          const Icon(Icons.terrain_rounded, color: Color(0xFFE7A27B), size: 19),
          const SizedBox(width: 9),
          const Text(
            'RIDGELINE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const Spacer(),
          const Text(
            'GO LIGHT. GO PREPARED.',
            style: TextStyle(
              color: Color(0xFFCFD7CD),
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  void _scrollToGuide() {
    final guideContext = _guideKey.currentContext;
    if (guideContext == null) return;
    Scrollable.ensureVisible(
      guideContext,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  String _formatAltitude(int altitude) =>
      altitude.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (match) => ',',
      );
}

class _AltitudeZone {
  const _AltitudeZone({
    required this.name,
    required this.range,
    required this.title,
    required this.additionalGear,
  });

  final String name;
  final String range;
  final String title;
  final List<_GearItem> additionalGear;
}

class _GearItem {
  const _GearItem({
    required this.name,
    required this.details,
    required this.icon,
    this.altitudeSpecific = false,
  });

  final String name;
  final String details;
  final IconData icon;
  final bool altitudeSpecific;
}

const _baseGear = [
  _GearItem(
    name: 'Layered clothing',
    details: 'Moisture-wicking base, warm mid-layer, and a wind- and waterproof shell.',
    icon: Icons.checkroom_rounded,
  ),
  _GearItem(
    name: 'Navigation',
    details: 'Map, compass, and a charged GPS device. Know your route before setting out.',
    icon: Icons.explore_rounded,
  ),
  _GearItem(
    name: 'Water & food',
    details: 'Carry more than you expect to need, plus easy-to-eat trail calories.',
    icon: Icons.water_drop_rounded,
  ),
  _GearItem(
    name: 'First aid & light',
    details: 'Personal first-aid kit, headlamp with spare batteries, and emergency shelter.',
    icon: Icons.health_and_safety_rounded,
  ),
];

const _zones = [
  _AltitudeZone(
    name: 'LOW ELEVATION',
    range: '0 – 2,500 m',
    title: 'Keep it simple. Stay ready.',
    additionalGear: [],
  ),
  _AltitudeZone(
    name: 'TREELINE',
    range: '2,500 – 4,000 m',
    title: 'Expect cooler, faster-changing weather.',
    additionalGear: [
      _GearItem(
        name: 'Warm hat & gloves',
        details: 'Pack insulating gloves and a warm hat, even on a sunny forecast.',
        icon: Icons.ac_unit_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Trekking poles',
        details: 'Useful support on long ascents and descents, especially with a pack.',
        icon: Icons.hiking_rounded,
        altitudeSpecific: true,
      ),
    ],
  ),
  _AltitudeZone(
    name: 'ALPINE',
    range: '4,000 – 5,500 m',
    title: 'Add protection for exposed terrain.',
    additionalGear: [
      _GearItem(
        name: 'Insulated layers',
        details: 'Bring a warm belay-style jacket and insulated hand protection.',
        icon: Icons.ac_unit_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Eye & sun protection',
        details: 'High-coverage sunglasses, sunscreen, and lip protection.',
        icon: Icons.wb_sunny_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Traction, if needed',
        details: 'Choose footwear and traction devices to match snow, ice, and route.',
        icon: Icons.terrain_rounded,
        altitudeSpecific: true,
      ),
    ],
  ),
  _AltitudeZone(
    name: 'HIGH ALTITUDE',
    range: '5,500 – 7,000 m',
    title: 'Cold, exposure, and team systems matter.',
    additionalGear: [
      _GearItem(
        name: 'Expedition insulation',
        details: 'A very warm parka, mitts, face covering, and spare dry layers.',
        icon: Icons.ac_unit_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Technical climbing kit',
        details: 'Rope, harness, helmet, and appropriate ice or snow tools for your route.',
        icon: Icons.construction_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Altitude-appropriate boots',
        details: 'Insulated boots selected for the route, conditions, and planned duration.',
        icon: Icons.hiking_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Team emergency plan',
        details: 'Reliable communications, agreed turnaround times, and a descent plan.',
        icon: Icons.groups_rounded,
        altitudeSpecific: true,
      ),
    ],
  ),
  _AltitudeZone(
    name: 'EXTREME ALTITUDE',
    range: '7,000 – 8,000 m',
    title: 'Specialist expedition territory.',
    additionalGear: [
      _GearItem(
        name: 'High-altitude expedition suit',
        details: 'Full-body insulation and expedition mitts, selected for local conditions.',
        icon: Icons.ac_unit_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Specialist boot system',
        details: 'Purpose-built high-altitude boots and compatible gaiters.',
        icon: Icons.hiking_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Technical climbing systems',
        details: 'Expedition-grade rope, harness, protection, and team safety equipment.',
        icon: Icons.construction_rounded,
        altitudeSpecific: true,
      ),
      _GearItem(
        name: 'Expedition support plan',
        details: 'Experienced leadership, communications, contingency and descent plans.',
        icon: Icons.groups_rounded,
        altitudeSpecific: true,
      ),
    ],
  ),
];

_AltitudeZone _zoneFor(double altitude) {
  if (altitude < 2500) return _zones[0];
  if (altitude < 4000) return _zones[1];
  if (altitude < 5500) return _zones[2];
  if (altitude < 7000) return _zones[3];
  return _zones[4];
}

class _ScaleLabel extends StatelessWidget {
  const _ScaleLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Text(
    label,
    style: const TextStyle(
      color: _moss,
      fontSize: 9,
      fontWeight: FontWeight.w600,
    ),
  );
}

class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sky = Paint()..color = const Color(0xFF324B3F);
    canvas.drawRect(Offset.zero & size, sky);

    final distant = Path()
      ..moveTo(size.width * 0.28, size.height)
      ..lineTo(size.width * 0.57, size.height * 0.19)
      ..lineTo(size.width * 0.66, size.height * 0.43)
      ..lineTo(size.width * 0.78, size.height * 0.29)
      ..lineTo(size.width, size.height * 0.73)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(distant, Paint()..color = const Color(0xFF405A4D));

    final snow = Path()
      ..moveTo(size.width * 0.57, size.height * 0.19)
      ..lineTo(size.width * 0.63, size.height * 0.36)
      ..lineTo(size.width * 0.59, size.height * 0.33)
      ..lineTo(size.width * 0.56, size.height * 0.42)
      ..lineTo(size.width * 0.54, size.height * 0.36)
      ..lineTo(size.width * 0.51, size.height * 0.40)
      ..close();
    canvas.drawPath(snow, Paint()..color = const Color(0xFFCED3C8));

    final foreground = Path()
      ..moveTo(size.width * 0.43, size.height)
      ..lineTo(size.width * 0.75, size.height * 0.45)
      ..lineTo(size.width * 0.87, size.height * 0.67)
      ..lineTo(size.width * 0.94, size.height * 0.56)
      ..lineTo(size.width, size.height * 0.67)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(foreground, Paint()..color = const Color(0xFF223A30));

    final ridge = Paint()
      ..color = const Color(0xFF809181)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final ridgeLine = Path()
      ..moveTo(size.width * 0.68, size.height * 0.58)
      ..lineTo(size.width * 0.75, size.height * 0.45)
      ..lineTo(size.width * 0.83, size.height * 0.64);
    canvas.drawPath(ridgeLine, ridge);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
