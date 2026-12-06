import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const FireAlertApp());
}

// ================= THEME & PALETTE =================

class AppColors {
  static const Color bg = Color(0xFF070B09);
  static const Color surface = Color(0xFF101713);
  static const Color surfaceHighlight = Color(0xFF16211B);
  static const Color border = Color(0x14FFFFFF); // เส้นขอบบางๆ เพิ่มมิติ

  static const Color primary = Color(0xFF2EE57D);
  static const Color textPrimary = Color(0xFFF2F6F4);
  static const Color textMuted = Color(0xFF8A9990);

  static const Color riskLow = Color(0xFF2EE57D);
  static const Color riskModerate = Color(0xFFE8D85A);
  static const Color riskHigh = Color(0xFFFF9F43);
  static const Color riskCritical = Color(0xFFFF4D4D);
}

// ================= APP =================

class FireAlertApp extends StatelessWidget {
  const FireAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FireAlert Thailand',
      locale: const Locale('th', 'TH'),
      supportedLocales: const [
        Locale('th', 'TH'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
          surface: AppColors.surface,
        ),
        dividerTheme: const DividerThemeData(
          color: AppColors.border,
          thickness: 1,
        ),
      ),
      home: const FireAlertHome(),
    );
  }
}

// ================= MAIN SHELL =================

class FireAlertHome extends StatefulWidget {
  const FireAlertHome({super.key});

  @override
  State<FireAlertHome> createState() => _FireAlertHomeState();
}

class _FireAlertHomeState extends State<FireAlertHome> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    DashboardPage(),
    MapPage(),
    AlertsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: IndexedStack(
                index: currentIndex,
                children: pages,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.primary.withValues(alpha: 0.16),
          selectedIndex: currentIndex,
          onDestinationSelected: (index) => setState(() => currentIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard, color: AppColors.primary),
              label: 'ภาพรวม',
            ),
            NavigationDestination(
              icon: Icon(Icons.radar_outlined),
              selectedIcon: Icon(Icons.radar, color: AppColors.primary),
              label: 'เรดาร์พื้นที่',
            ),
            NavigationDestination(
              icon: Badge(
                label: Text('2'),
                backgroundColor: AppColors.riskHigh,
                child: Icon(Icons.notifications_none),
              ),
              selectedIcon: Icon(Icons.notifications, color: AppColors.primary),
              label: 'แจ้งเตือน',
            ),
            NavigationDestination(
              icon: Icon(Icons.tune_outlined),
              selectedIcon: Icon(Icons.tune, color: AppColors.primary),
              label: 'ตั้งค่า',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.2),
                  AppColors.primary.withValues(alpha: 0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: const Icon(
              Icons.local_fire_department_rounded,
              color: AppColors.primary,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'FireAlert',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(width: 8),
                    StatusPill(label: 'จำลองระบบ', color: AppColors.riskHigh),
                  ],
                ),
                SizedBox(height: 2),
                Text(
                  'ศูนย์เฝ้าระวังไฟป่าและหมอกควันแห่งชาติ',
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: AppColors.border),
              ),
            ),
            onPressed: () => _showEmergencyDialog(context),
            tooltip: 'สายด่วนฉุกเฉิน',
            icon: const Icon(
              Icons.emergency_share_outlined,
              color: AppColors.riskCritical,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  void _showEmergencyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
        title: const Row(
          children: [
            Icon(Icons.phone_in_talk, color: AppColors.riskCritical),
            SizedBox(width: 10),
            Text('แจ้งเหตุฉุกเฉิน 24 ชม.', style: TextStyle(fontSize: 18)),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            EmergencyRow(
              number: '1362',
              agency: 'กรมอุทยานแห่งชาติ สัตว์ป่า และพันธุ์พืช',
            ),
            Divider(),
            EmergencyRow(
              number: '1784',
              agency: 'กรมป้องกันและบรรเทาสาธารณภัย (ปภ.)',
            ),
            Divider(),
            EmergencyRow(
              number: '199',
              agency: 'ศูนย์วิทยุพระราม (แจ้งเหตุเพลิงไหม้)',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิดหน้าต่าง', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

// ================= DASHBOARD =================

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'สถานการณ์ภาพรวม',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'อัปเดต 08:30 น.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),

        // HERO STATUS CARD
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF132A1D), AppColors.surface],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.35),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified_user, color: AppColors.primary, size: 14),
                        SizedBox(width: 6),
                        Text(
                          'ดัชนีความเสี่ยงภาพรวม',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'ระดับ 1 / 4',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'ความเสี่ยงต่ำ',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.shield_rounded,
                    color: AppColors.primary,
                    size: 44,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'สภาพอากาศโดยรวมอยู่ในเกณฑ์ปกติ ไม่พบกลุ่มควันหนาแน่นผิดปกติในพื้นที่เฝ้าระวังหลัก',
                style: TextStyle(color: AppColors.textMuted, fontSize: 12.5, height: 1.4),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        const SectionHeader(
          title: 'ดัชนีชี้วัดสำคัญ',
          subtitle: 'ข้อมูลจำลองอ้างอิงมาตรฐานดาวเทียม',
        ),

        const Row(
          children: [
            Expanded(
              child: MetricCard(
                icon: Icons.satellite_alt_rounded,
                title: 'จุดความร้อน (Hotspot)',
                value: '18',
                unit: 'จุดทั่วประเทศ',
                source: 'ที่มา: GISTDA (VIIRS)',
                color: AppColors.riskHigh,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: MetricCard(
                icon: Icons.air_rounded,
                title: 'ค่าเฉลี่ย PM2.5',
                value: '28.4',
                unit: 'µg/m³ (ปานกลาง)',
                source: 'ที่มา: กรมควบคุมมลพิษ',
                color: AppColors.primary,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),
        const SectionHeader(
          title: 'เกณฑ์ระดับการแจ้งเตือน',
          subtitle: 'มาตรฐานการเฝ้าระวัง 4 ระดับ',
        ),

        const RiskLevelTile(
          color: AppColors.riskLow,
          level: 'ระดับ 1',
          title: 'ปกติ (เฝ้าระวังทั่วไป)',
          subtitle: 'ไม่พบจุดความร้อนในพื้นที่ป่าอนุรักษ์ คุณภาพอากาศอยู่ในเกณฑ์ดี',
        ),
        const RiskLevelTile(
          color: AppColors.riskModerate,
          level: 'ระดับ 2',
          title: 'เฝ้าระวัง (เริ่มมีความเสี่ยง)',
          subtitle: 'พบจุดความร้อนในพื้นที่เกษตรใกล้แนวป่า เตรียมความพร้อมเจ้าหน้าที่',
        ),
        const RiskLevelTile(
          color: AppColors.riskHigh,
          level: 'ระดับ 3',
          title: 'เสี่ยงสูง (แจ้งเตือนภัย)',
          subtitle: 'เกิดไฟป่าลุกลามหรือค่าฝุ่นเกินมาตรฐาน หลีกเลี่ยงการเข้าพื้นที่',
        ),
        const RiskLevelTile(
          color: AppColors.riskCritical,
          level: 'ระดับ 4',
          title: 'วิกฤต (อพยพ / ปฏิบัติการด่วน)',
          subtitle: 'ไฟป่าเข้าใกล้เขตชุมชน ปฏิบัติตามคำสั่งเจ้าหน้าที่อย่างเคร่งครัด',
        ),

        const SizedBox(height: 20),
        const DisclaimerFooter(),
      ],
    );
  }
}

// ================= MAP / RADAR PAGE =================

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  String selectedProvince = 'เชียงใหม่';

  final Map<String, Map<String, dynamic>> provinceData = {
    'เชียงใหม่': {
      'status': 'เฝ้าระวัง (ระดับ 2)',
      'color': AppColors.riskModerate,
      'hotspots': '7 จุด (อ.จอมทอง, อ.ฮอด)',
      'pm25': '44.2 µg/m³',
      'wind': 'ตะวันตกเฉียงใต้ 12 กม./ชม.',
    },
    'เชียงราย': {
      'status': 'ปกติ (ระดับ 1)',
      'color': AppColors.riskLow,
      'hotspots': '2 จุด (อ.แม่สรวย)',
      'pm25': '31.0 µg/m³',
      'wind': 'ใต้ 9 กม./ชม.',
    },
    'แม่ฮ่องสอน': {
      'status': 'เสี่ยงสูง (ระดับ 3)',
      'color': AppColors.riskHigh,
      'hotspots': '9 จุด (อ.ปาย, อ.แม่สะเรียง)',
      'pm25': '68.5 µg/m³',
      'wind': 'ตะวันตก 15 กม./ชม.',
    },
    'ลำปาง': {
      'status': 'ปกติ (ระดับ 1)',
      'color': AppColors.riskLow,
      'hotspots': '0 จุด',
      'pm25': '29.8 µg/m³',
      'wind': 'ตะวันออกเฉียงใต้ 10 กม./ชม.',
    },
    'น่าน': {
      'status': 'ปกติ (ระดับ 1)',
      'color': AppColors.riskLow,
      'hotspots': '0 จุด',
      'pm25': '24.1 µg/m³',
      'wind': 'ใต้ 8 กม./ชม.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final currentData = provinceData[selectedProvince]!;
    final Color statusColor = currentData['color'] as Color;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        const Text(
          'เรดาร์จุดความร้อนรายจังหวัด',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // SIMULATED RADAR VIEWPORT
        Container(
          height: 220,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
            gradient: RadialGradient(
              colors: [
                statusColor.withValues(alpha: 0.14),
                AppColors.surface,
              ],
              radius: 0.85,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Radar Rings
              Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
                ),
              ),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.my_location, size: 36, color: statusColor),
                  const SizedBox(height: 10),
                  Text(
                    'พิกัดเรดาร์: จ.$selectedProvince',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'เลเยอร์แผนที่ดาวเทียม (โหมดจำลองการแสดงผล)',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                  ),
                ],
              ),
              Positioned(
                top: 12,
                right: 12,
                child: StatusPill(label: 'VIIRS 375m', color: AppColors.primary),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
        const Text(
          'เลือกพื้นที่ติดตาม',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 8),

        DropdownButtonFormField<String>(
          value: selectedProvince,
          dropdownColor: AppColors.surfaceHighlight,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.location_on_outlined, color: AppColors.primary),
            filled: true,
            fillColor: AppColors.surface,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
          items: provinceData.keys.map((p) {
            return DropdownMenuItem(value: p, child: Text(p));
          }).toList(),
          onChanged: (value) {
            if (value != null) setState(() => selectedProvince = value);
          },
        ),

        const SizedBox(height: 16),

        // PROVINCE DETAIL CARD
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'จังหวัด$selectedProvince',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  StatusPill(
                    label: currentData['status'] as String,
                    color: statusColor,
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(),
              ),
              InfoLine(
                icon: Icons.local_fire_department_outlined,
                title: 'จุดความร้อนสะสม (24 ชม.)',
                value: currentData['hotspots'] as String,
              ),
              InfoLine(
                icon: Icons.air,
                title: 'คุณภาพอากาศ (PM2.5)',
                value: currentData['pm25'] as String,
              ),
              InfoLine(
                icon: Icons.explore_outlined,
                title: 'ทิศทางและความเร็วลม',
                value: currentData['wind'] as String,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ================= ALERTS PAGE =================

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: const [
        Text(
          'ศูนย์ประกาศแจ้งเตือน',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          'บันทึกการแจ้งเตือนภัยและรายงานคุณภาพอากาศอัตโนมัติ',
          style: TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
        SizedBox(height: 20),

        AlertFeedCard(
          icon: Icons.warning_amber_rounded,
          color: AppColors.riskHigh,
          badge: 'เฝ้าระวังสูง',
          time: 'วันนี้ • 07:45 น.',
          location: 'อ.ปาย จ.แม่ฮ่องสอน',
          title: 'ตรวจพบกลุ่มจุดความร้อน 9 จุดในเขตป่าสงวน',
          subtitle: 'ดาวเทียม Suomi NPP ตรวจพบค่าความร้อนสูง แจ้งชุดปฏิบัติการภาคพื้นดินเข้าตรวจสอบแล้ว',
        ),

        AlertFeedCard(
          icon: Icons.air_rounded,
          color: AppColors.riskModerate,
          badge: 'คุณภาพอากาศ',
          time: 'วันนี้ • 06:00 น.',
          location: 'ภาคเหนือตอนบน',
          title: 'ค่าฝุ่นละออง PM2.5 เริ่มมีผลกระทบต่อสุขภาพ',
          subtitle: 'ประชาชนกลุ่มเสี่ยงควรสวมหน้ากากป้องกันฝุ่นเมื่ออยู่กลางแจ้ง',
        ),

        AlertFeedCard(
          icon: Icons.verified_outlined,
          color: AppColors.primary,
          badge: 'ระบบพร้อมทำงาน',
          time: 'เมื่อวาน • 18:00 น.',
          location: 'ระบบส่วนกลาง',
          title: 'เชื่อมต่อโครงข่ายจำลองข้อมูลสำเร็จ',
          subtitle: 'ระบบกำลังแสดงผลข้อมูลตัวอย่างเพื่อทดสอบการแจ้งเตือนล่วงหน้า',
        ),
      ],
    );
  }
}

// ================= SETTINGS PAGE =================

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool fireAlerts = true;
  bool pmAlerts = true;
  bool gpsTracking = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        const Text(
          'การตั้งค่าระบบ',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        const SectionHeader(title: 'การแจ้งเตือนอัตโนมัติ'),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              SwitchListTile(
                value: fireAlerts,
                activeColor: AppColors.primary,
                title: const Text('แจ้งเตือนจุดความร้อนใกล้เคียง', style: TextStyle(fontSize: 15)),
                subtitle: const Text('แจ้งเตือนทันทีเมื่อพบไฟป่าในรัศมี 10 กม.', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                onChanged: (v) => setState(() => fireAlerts = v),
              ),
              const Divider(height: 1),
              SwitchListTile(
                value: pmAlerts,
                activeColor: AppColors.primary,
                title: const Text('แจ้งเตือนค่าฝุ่น PM2.5 เกินมาตรฐาน', style: TextStyle(fontSize: 15)),
                subtitle: const Text('แจ้งเตือนเมื่อค่าฝุ่นสูงกว่า 37.5 µg/m³', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                onChanged: (v) => setState(() => pmAlerts = v),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        const SectionHeader(title: 'พิกัดและความเป็นส่วนตัว'),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: SwitchListTile(
            value: gpsTracking,
            activeColor: AppColors.primary,
            title: const Text('ระบุตำแหน่งอัตโนมัติ (GPS)', style: TextStyle(fontSize: 15)),
            subtitle: const Text('ใช้คำนวณระยะห่างจากจุดเกิดเหตุ (ยังไม่เปิดใช้งานจริง)', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
            onChanged: (v) => setState(() => gpsTracking = v),
          ),
        ),

        const SizedBox(height: 24),
        const SectionHeader(title: 'ข้อมูลระบบและแหล่งอ้างอิง'),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: const Column(
            children: [
              ListTile(
                leading: Icon(Icons.satellite_alt, color: AppColors.primary),
                title: Text('แหล่งข้อมูลจุดความร้อน', style: TextStyle(fontSize: 14)),
                subtitle: Text('GISTDA / NASA FIRMS (VIIRS & MODIS)', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.cloud_outlined, color: AppColors.primary),
                title: Text('แหล่งข้อมูลคุณภาพอากาศ', style: TextStyle(fontSize: 14)),
                subtitle: Text('กรมควบคุมมลพิษ (Air4Thai)', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.verified_outlined, color: AppColors.primary),
                title: Text('เวอร์ชันซอฟต์แวร์', style: TextStyle(fontSize: 14)),
                subtitle: Text('v1.2.0-prototype (Simulation Build)', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ================= REUSABLE WIDGETS =================

class StatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const StatusPill({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ],
        ],
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final String source;
  final Color color;

  const MetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    required this.source,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 14),
          Text(title, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(unit, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          Text(
            source,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class RiskLevelTile extends StatelessWidget {
  final Color color;
  final String level;
  final String title;
  final String subtitle;

  const RiskLevelTile({
    super.key,
    required this.color,
    required this.level,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      level,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AlertFeedCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String badge;
  final String time;
  final String location;
  final String title;
  final String subtitle;

  const AlertFeedCard({
    super.key,
    required this.icon,
    required this.color,
    required this.badge,
    required this.time,
    required this.location,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusPill(label: badge, color: color),
              const Spacer(),
              Text(time, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location,
                      style: TextStyle(color: color, fontSize: 11.5, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12, height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class InfoLine extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoLine({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textMuted),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class EmergencyRow extends StatelessWidget {
  final String number;
  final String agency;

  const EmergencyRow({super.key, required this.number, required this.agency});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.riskCritical.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              number,
              style: const TextStyle(
                color: AppColors.riskCritical,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              agency,
              style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class DisclaimerFooter extends StatelessWidget {
  const DisclaimerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppColors.textMuted, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'หมายเหตุ: เวอร์ชันต้นแบบ (Prototype) ใช้ชุดข้อมูลจำลองเพื่อแสดงประสิทธิภาพการประมวลผล '
              'หากเกิดเหตุฉุกเฉินโปรดติดต่อสายด่วน 1362 หรือ 1784 ทันที',
              style: TextStyle(color: AppColors.textMuted, fontSize: 11.5, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}