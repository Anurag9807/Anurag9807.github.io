import 'dart:ui';
import 'extras.dart';
import 'fabs.dart';
import 'insights.dart';
import 'appstore.dart';
import 'landing.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// ---- Edit these to update your portfolio ----
const kName = 'Anurag Pratap Singh';
const kRole = 'Mobile Application Developer · Flutter';
const kTagline =
    'Building robust, scalable, high-performance cross-platform apps.';
const kCompany = 'Bharuwa Solutions Pvt. Ltd.';
const kCompanyUrl = 'https://www.bharuwasolutions.com';
const kLocation = 'Haridwar, Uttarakhand 249405';
const kHometown = 'Fatehpur, Uttar Pradesh';
const kGithub = 'https://github.com/Anurag9807';
const kLinkedin = 'https://www.linkedin.com/in/anurag-pratap-singh-34003b303';
const kX = 'https://x.com/anuragprata9807?s=21';
const kFacebook = 'https://www.facebook.com/share/18Lgx4kQ6v/?mibextid=wwXIfr';
const kSnapchat = 'https://snapchat.com/t/95CUvJQV';
const kInstagram = 'https://www.instagram.com/anuragpratap9807?igsh=MTZmcjlnaDZ2ZHZ4eA==';
const kEmail = 'mailto:anuragsingh9807@gmail.com';
const kEmailText = 'anuragsingh9807@gmail.com';
const kPhone = 'tel:+919807237945';
const kPhoneText = '+91 98072 37945';

const about = <String>[
  '4.7+ years of professional Flutter experience, complemented by 2+ years of React Native and 3+ years of Android development with Kotlin.',
  'Working on: Flutter and React Native apps, including healthcare and service-based apps like B-HMS and ambulance management systems.',
  'Looking to collaborate on: UI/UX-focused apps, API integration and real-world production apps.',
  'Looking for help with: app performance optimization, advanced state management and scaling apps for large user bases.',
  'Currently learning: advanced React Native architecture, Flutter performance optimization and secure data handling.',
  'Delivered: 100+ projects across healthcare, retail POS, ERP/WMS, surveys, delivery and cooperative (Sahakari) apps.',
  'Fun fact: I love turning complex app ideas into clean, modern UI designs.',
];

const techStack = <String>[
  'Flutter', 'Kotlin', 'Swift', 'JavaScript', 'C++', 'C',
  'Firebase', 'SQLite', 'MySQL', 'Google Cloud', 'AWS', 'NVIDIA',
  'Figma', 'Adobe XD', 'Photoshop', 'Postman', 'Jira',
];

// ---- Apps live on Google Play (name, link) ----
const playApps = <(String, String)>[
  ('Hospital Healthcare App', 'https://play.google.com/store/apps/details?id=hospital.healthcare.app'),
  ('Sarvodaya Diagnostics', 'https://play.google.com/store/apps/details?id=com.sarvodaya_diagnostic'),
  ('Sarvodaya Fleet App', 'https://play.google.com/store/apps/details?id=com.fleet.fleet_app.sarvodaya'),
  ('Sarvodaya Phlebo App', 'https://play.google.com/store/apps/details?id=com.bharuwa.sarvodaya.phlebo'),
  ('Sarvodaya 360', 'https://play.google.com/store/apps/details?id=sarvodaya.healthcare.sarvodaya360'),
  ('CSC Safar', 'https://play.google.com/store/apps/details?id=com.cscsafarmobile'),
  ('Bharuwa BHMS', 'https://play.google.com/store/apps/details?id=com.bharuwa.bhms'),
  ('HR Konnect', 'https://play.google.com/store/apps/details?id=com.bharuwa.hrkonnect'),
  ('Patanjali iClick', 'https://play.google.com/store/apps/details?id=com.iclick.patanjali'),
  ('Bharad Schools', 'https://play.google.com/store/apps/details?id=com.vidyalaya.bharadschools'),
  ('Hyderabad Water (HMWSSB)', 'https://play.google.com/store/apps/details?id=com.hyderabadwater.hmwssb'),
];

// Project names from my work log (add more here)
const allApps = <String>[
  'Aqualite App', 'Aqualite Reward Flutter', 'FOCI', 'Millet Survey',
  'Anubhutidham', 'B-Live', 'B-Pay', 'B-ERP / Chilling App', 'KV Mart',
  'Pakwan Dairy', 'CRM360', 'School Management', 'School Management PCA',
  'Dana Pani', 'Delivery App', 'Order Me', 'Order Me iOS', 'Orient',
  'Patanjali Order Me', 'Sintext', 'Welspun', 'Border Flutter App',
  'Inventory', 'Haritkranti', 'B-HMS', 'B2C Shahakari', 'B2B Shahakari',
  'Opti Assets', 'Irula', 'Sarvodaya Phlebo', 'Sarvodaya Hospital',
  'Fisheries', 'Anganwadi', 'Kasturi Cotton', 'B-Live Retailer',
  'WMS Gopal Traders', 'B-HMS Nalco', 'B-Expense', 'Nithub', 'Sewa Service',
  'Bits', 'DKD Machine', 'PI POS', 'Kribhco Asset Management', 'DKD Android',
  'Vedic Manas Yaga', 'ERP WMS Flutter', 'PI Posgrey',
  'B-Live Retailer Posgrey', 'BST Mahila Samiti', 'Delivery App Flutter',
  'Sumadhu', 'B-Maintenance Flutter', 'BPOS Touch Amul',
  'B-Live Retailer POS Amul', 'B Touch POS', 'B-Live Retailer Sahakari',
  'PI Sahakari', 'WMS Sahakari', 'B Vendor', 'B-Live PI Android',
  'PI B-Live Lib', 'B-POS Retailer', 'ERP WMS Android', 'iRula Android',
  'BPOS WMS', 'B2B Sahakari Android', 'ERP Vendor', 'DKD Lab', 'WMS PI',
  'B-POS Account', 'DKD Automation', 'B-POS Support', 'Syntex CRM',
  'B-Live Sahakari', 'Bharat Swabhiman', 'Retailer App', 'B-Order',
  'Rural Survey App', 'Aatmnirbhar Citizen App', 'Tribal Supplier',
  'Vishwakarma Survey', 'B-Dlight', 'Reliable Mart', 'E-Order',
  'B-Order YashoGanga', 'HMS Android', 'Tribal Village Survey', 'Tribal User',
  'Nalco Kiosk Machine', 'Farmer Registry Admin', 'HMS Flutter',
];

// ---- Responsive helper ----
bool isMobile(BuildContext c) => MediaQuery.sizeOf(c).width <= 860;

// ---- Theme (light + dark) ----
final darkMode = ValueNotifier<bool>(false);

class C {
  static bool get d => darkMode.value;
  static Color get bg => d ? const Color(0xFF0F172A) : const Color(0xFFF6F7FB);
  static Color get surface => d ? const Color(0xFF1E293B) : Colors.white;
  static Color get ink => d ? const Color(0xFFF2F4F8) : const Color(0xFF0D1321);
  static Color get muted => d ? const Color(0xFFB6C2D9) : const Color(0xFF5B6478);
  static Color get line => d ? const Color(0xFF334155) : const Color(0xFFDCE1EA);
  static Color get accent => d ? const Color(0xFF7C93FF) : const Color(0xFF3A5BFF);
}

TextStyle t(double s, {FontWeight w = FontWeight.w400, Color? c, double h = 1.4}) =>
    TextStyle(fontSize: s, fontWeight: w, color: c ?? C.ink, height: h);

BoxDecoration deco() => BoxDecoration(
  color: C.surface,
  borderRadius: BorderRadius.circular(20),
  border: Border.all(color: C.line),
);

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: darkMode,
    builder: (context, d, _) => MaterialApp(
      title: '$kName – Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, fontFamily: GoogleFonts.outfit().fontFamily,
        brightness: d ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: C.bg,
        colorScheme: ColorScheme.fromSeed(
            seedColor: C.accent,
            brightness: d ? Brightness.dark : Brightness.light),
      ),
      home: HomePage(), // ignore: prefer_const_constructors
    ),
  );
}

Future<void> openUrl(String url) async {
  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}

String catOf(String n) {
  final s = n.toLowerCase();
  if (RegExp(r'hms|hospital|phlebo|dkd lab').hasMatch(s)) return 'Healthcare';
  if (RegExp(r'survey|registry|citizen|tribal|anganwadi|fisheries').hasMatch(s)) return 'Survey & Govt';
  if (RegExp(r'pos|retailer|mart|vendor').hasMatch(s)) return 'Retail & POS';
  if (RegExp(r'erp|wms|inventory|asset|maintenance|expense').hasMatch(s)) return 'ERP & Ops';
  if (RegExp(r'\border\b|delivery').hasMatch(s)) return 'Orders & Delivery';
  if (RegExp(r'sahakari|shahakari|mahila').hasMatch(s)) return 'Sahakari';
  return 'Other';
}

Color colorOf(String n, [double shift = 0]) {
  final h = n.codeUnits.fold<int>(7, (a, c) => (a * 31 + c) & 0xFFFFFF);
  return HSLColor.fromAHSL(1, ((h % 360) + shift) % 360, 0.68, 0.52).toColor();
}

String initials(String n) {
  final w = n.split(RegExp(r'[\s\-/]+')).where((e) => e.isNotEmpty).toList();
  return w.take(2).map((e) => e[0].toUpperCase()).join();
}

Widget iconBox(String n, double size) => Container(
  width: size,
  height: size,
  alignment: Alignment.center,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(size * .28),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [colorOf(n), colorOf(n, 40)],
    ),
    boxShadow: [
      BoxShadow(
          color: colorOf(n).withValues(alpha: .35),
          blurRadius: 12,
          offset: const Offset(0, 6)),
    ],
  ),
  child: Text(initials(n),
      style: TextStyle(
          color: Colors.white,
          fontSize: size * .34,
          fontWeight: FontWeight.w800)),
);

const featured = <(String, String, String, List<String>)>[
  ('B-HMS', 'Healthcare', 'Hospital and health management app that brings patient and service workflows into one simple mobile experience.', ['Flutter', 'Firebase', 'REST API']),
  ('Ambulance Management System', 'Service app', 'Request, assign and manage ambulances quickly, built for real-world production use.', ['Flutter', 'React Native', 'API integration']),
  ('B-POS Retail Suite', 'Retail & POS', 'Point-of-sale and retailer apps used across multiple cooperative and retail clients.', ['Flutter', 'Android', 'Offline sync']),
];

const skillGroups = <String, List<String>>{
  'Mobile': ['Flutter', 'Dart', 'React Native', 'Kotlin', 'Swift'],
  'State & Storage': ['GetX', 'Provider', 'Bloc', 'Riverpod', 'SQLite', 'Hive', 'SharedPreferences'],
  'Backend, Cloud & Realtime': ['REST APIs', 'Socket.IO', 'Agora', 'Firebase', 'Google Cloud', 'AWS', 'MySQL'],
  'Security': ['AES encryption', 'Token-based auth', 'Encrypted payloads'],
  'Design & Tools': ['Figma', 'Adobe XD', 'Photoshop', 'Postman', 'Jira', 'JavaScript', 'C++', 'C'],
};

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String q = '';
  String cat = 'All';
  final sc = ScrollController();
  final keys = {for (final k in ['about', 'work', 'apps', 'exp', 'contact']) k: GlobalKey()};
  static const cats = ['All', 'Healthcare', 'Retail & POS', 'ERP & Ops', 'Orders & Delivery', 'Survey & Govt', 'Sahakari', 'Other'];
  static const navItems = {'About': 'about', 'Work': 'work', 'Experience': 'exp', 'Contact': 'contact'};

  @override
  void dispose() {
    sc.dispose();
    super.dispose();
  }

  void go(String k) {
    if (k == 'home') {
      if (sc.hasClients) {
        sc.animateTo(0,
            duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
      }
      return;
    }
    final c = keys[k]?.currentContext;
    if (c != null) {
      Scrollable.ensureVisible(c,
          duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 860;
    final shown = allApps
        .where((a) => (cat == 'All' || catOf(a) == cat) && a.toLowerCase().contains(q.toLowerCase()))
        .toList();
    final sub = t(wide ? 15 : 14, c: C.muted);
    return Scaffold(floatingActionButton: Fabs(sc: sc),
      body: Stack(children: [
        const Positioned.fill(child: Aurora()),
        SafeArea(
          child: Column(children: [
            TopBar(wide: wide, onGo: go),
            Expanded(
              child: SingleChildScrollView(
                controller: sc,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: wide ? 40 : 16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        HeroSection(onContact: () => go('contact'), onWork: () => go('work')),
                        _stats(),
                        _sec(null, 'What I do best'),
                        _capsGrid(wide),
                        _sec('work', 'Featured work'),
                        _work(wide),
                        _sec('apps', 'Live on Google Play'),
                        Text('Apps published on the Play Store. Tap any card to open it.', style: sub),
                        const SizedBox(height: 16),
                        _play(wide), AppStoreSection(), // ignore: prefer_const_constructors
                        _sec(null, 'Project portfolio'),
                        Text('100+ apps and platforms. Search by name, filter by domain, tap an icon for details.', style: sub),
                        const SizedBox(height: 16),
                        _wall(shown),
                        InsightsSection(), // ignore: prefer_const_constructors
                        _sec('exp', 'Experience'),
                        _exp(),
                        _sec('about', 'About & skills'),
                        for (final a in about) _bullet(a),
                        const SizedBox(height: 16),
                        for (final e in skillGroups.entries) ...[
                          Text(e.key, style: t(13, w: FontWeight.w700, c: C.muted)),
                          const SizedBox(height: 8),
                          Wrap(spacing: 8, runSpacing: 8, children: [for (final s in e.value) _chip(s)]),
                          const SizedBox(height: 16),
                        ],
                        ContactSection(key: keys['contact']),
                        Padding(
                          padding: EdgeInsets.only(top: 40, bottom: wide ? 40 : 120),
                          child: Text('© $kName · Built with Flutter', style: t(13, c: C.muted)),
                        ),
                      ]),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
        if (!wide)
          Positioned(
            left: 16,
            right: 16,
            bottom: 12 + MediaQuery.viewPaddingOf(context).bottom,
            child: _bottomBar(),
          ),
      ]),
    );
  }

  // Mobile: floating bottom navigation
  Widget _bottomBar() {
    const items = <(IconData, String, String)>[
      (Icons.home_rounded, 'Home', 'home'),
      (Icons.work_outline_rounded, 'Work', 'work'),
      (Icons.apps_rounded, 'Apps', 'apps'),
      (Icons.timeline_rounded, 'Journey', 'exp'),
      (Icons.mail_outline_rounded, 'Contact', 'contact'),
    ];
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .18), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: C.surface.withValues(alpha: .86),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: C.line),
            ),
            child: Row(children: [
              for (final i in items)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => go(i.$3),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(i.$1, size: 22, color: C.ink),
                        const SizedBox(height: 2),
                        Text(i.$2, style: t(10.5, w: FontWeight.w600, c: C.muted, h: 1.2)),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _nav(bool wide) => ClipRect(child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: wide ? 40 : 16, vertical: wide ? 8 : 2),
        decoration: BoxDecoration(color: C.bg.withValues(alpha: .55), border: Border(bottom: BorderSide(color: C.line))),
        child: Row(children: [
          Expanded(
            child: Text(kName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t(wide ? 18 : 16, w: FontWeight.w800)),
          ),
          if (wide)
            for (final e in navItems.entries)
              TextButton(onPressed: () => go(e.value), child: Text(e.key, style: t(14, c: C.muted))),
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => darkMode.value = !darkMode.value,
            icon: Icon(C.d ? Icons.light_mode : Icons.dark_mode, color: C.ink),
          ),
        ]),
      )));

  Widget _sec(String? k, String title) {
    final m = isMobile(context);
    return Reveal(
      child: Padding(
        key: k == null ? null : keys[k],
        padding: EdgeInsets.only(top: m ? 44 : 80, bottom: m ? 12 : 16),
        child: m
            ? Row(children: [
                Container(
                  width: 4,
                  height: 22,
                  decoration: BoxDecoration(color: C.accent, borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: t(22, w: FontWeight.w800, h: 1.15))),
              ])
            : SectionTitle(title),
      ),
    );
  }

  Widget _infoCard() {
    Widget row(IconData i, String s, {String? url}) => InkWell(
      onTap: url == null ? null : () => openUrl(url),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(children: [
          Icon(i, size: 18, color: C.accent),
          const SizedBox(width: 12),
          Expanded(child: Text(s, style: t(14, w: FontWeight.w600, h: 1.3))),
          if (url != null) Icon(Icons.open_in_new, size: 14, color: C.muted),
        ]),
      ),
    );
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: C.surface.withValues(alpha: .7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: C.line),
      ),
      child: Column(children: [
        row(Icons.business_center_outlined, 'Working at $kCompany', url: kCompanyUrl),
        Divider(height: 1, color: C.line),
        row(Icons.location_on_outlined, 'Based in $kLocation'),
        Divider(height: 1, color: C.line),
        row(Icons.home_outlined, 'Hometown: $kHometown'),
      ]),
    );
  }

  Widget _hero(bool wide) {
    final ca = wide ? CrossAxisAlignment.start : CrossAxisAlignment.center;
    final ta = wide ? TextAlign.start : TextAlign.center;
    final left = Column(crossAxisAlignment: ca, children: [
      // Profile photo
      Container(
        width: wide ? 120 : 112,
        height: wide ? 120 : 112,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: C.accent, width: 3),
          boxShadow: [
            BoxShadow(
              color: C.accent.withValues(alpha: .3),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            'assets/images/my1.png',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
      ),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: .15), borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.circle, size: 8, color: Colors.green),
          const SizedBox(width: 6),
          Text('Open to opportunities', style: t(13, w: FontWeight.w600)),
        ]),
      ),
      SizedBox(height: wide ? 20 : 16),
      Text(kName, textAlign: ta, style: t(wide ? 56 : 34, w: FontWeight.w900, h: 1.05)),
      const SizedBox(height: 10),
      Text(kRole, textAlign: ta, style: t(wide ? 22 : 16, w: FontWeight.w700, c: C.accent)),
      const SizedBox(height: 16),
      if (wide)
        Wrap(spacing: 10, runSpacing: 10, children: [
          _pill(Icons.business_center_outlined, 'Working at Bharuwa Solutions Pvt. Ltd.', url: kCompanyUrl),
          _pill(Icons.location_on_outlined, 'Based in $kLocation'),
          _pill(Icons.home_outlined, 'Hometown: $kHometown'),
        ])
      else
        _infoCard(),
      const SizedBox(height: 18),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: Text(
            '4.7+ years building scalable, production-ready mobile apps in Flutter, backed by 2+ years of React Native and 3+ years of Android (Kotlin). Focused on enterprise and healthcare.',
            textAlign: ta,
            style: t(wide ? 17 : 15, c: C.muted, h: 1.55)),
      ),
      const SizedBox(height: 24),
      if (wide)
        Wrap(spacing: 12, runSpacing: 12, children: [
          _btn('GitHub', Icons.code, kGithub, fg: C.bg, fill: C.ink),
          _btn('LinkedIn', Icons.work_outline, kLinkedin, fg: C.ink),
          _btn('X', Icons.alternate_email, kX, fg: C.ink),
          _btn('Instagram', Icons.camera_alt_outlined, kInstagram, fg: C.ink),
          _btn('Facebook', Icons.facebook, kFacebook, fg: C.ink),
          _btn('Snapchat', Icons.chat_bubble_outline, kSnapchat, fg: C.ink),
        ])
      else
        Column(children: [
          SizedBox(
            width: double.infinity,
            child: _btn('Contact me', Icons.send_rounded, '', fg: Colors.white, fill: C.accent, onTap: () => go('contact')),
          ),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _btn('GitHub', Icons.code, kGithub, fg: C.ink, compact: true)),
            const SizedBox(width: 8),
            Expanded(child: _btn('LinkedIn', Icons.work_outline, kLinkedin, fg: C.ink, compact: true)),
            const SizedBox(width: 8),
            Expanded(child: _btn('X', Icons.alternate_email, kX, fg: C.ink, compact: true)),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: _btn('Instagram', Icons.camera_alt_outlined, kInstagram, fg: C.ink, compact: true)),
            const SizedBox(width: 8),
            Expanded(child: _btn('Facebook', Icons.facebook, kFacebook, fg: C.ink, compact: true)),
            const SizedBox(width: 8),
            Expanded(child: _btn('Snapchat', Icons.chat_bubble_outline, kSnapchat, fg: C.ink, compact: true)),
          ]),
        ]),
    ]);
    return Padding(
      padding: EdgeInsets.only(top: wide ? 56 : 20, bottom: wide ? 40 : 24),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (c, v, child) => Opacity(
            opacity: v, child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: child)),
        child: wide
            ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(flex: 6, child: left),
          const SizedBox(width: 40),
          Expanded(flex: 5, child: Column(children: [Portrait(), const SizedBox(height: 24), _codeCard()])),
        ])
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: double.infinity, child: left),
          const SizedBox(height: 28), Portrait(), const SizedBox(height: 24), _codeCard(),
        ]),
      ),
    );
  }

  Widget _dot(Color c) => Container(
      width: 10, height: 10, margin: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(color: c, shape: BoxShape.circle));

  Widget _codeCard() {
    const src = "class AnuragPratapSingh extends Developer {\n  final skills = ['Flutter', 'React Native'];\n  final shipped = 100;\n\n  Future<App> build(Idea idea) async {\n    return idea.design().code().ship();\n  }\n}";
    final re = RegExp(r"(class|extends|final|Future|async|return)|('[^']*')|(\d+)");
    final spans = <TextSpan>[];
    var last = 0;
    for (final m in re.allMatches(src)) {
      if (m.start > last) spans.add(TextSpan(text: src.substring(last, m.start)));
      final col = m[1] != null
          ? const Color(0xFFC792EA)
          : m[2] != null ? const Color(0xFFC3E88D) : const Color(0xFFF78C6C);
      spans.add(TextSpan(text: m[0], style: TextStyle(color: col)));
      last = m.end;
    }
    spans.add(TextSpan(text: src.substring(last)));
    final mob = isMobile(context);
    final code = Text.rich(TextSpan(
      style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 13.5,
          height: 1.6,
          color: const Color(0xFFD6DEEB)),
      children: spans,
    ));
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(mob ? 16 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1320),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: C.accent.withValues(alpha: .25), blurRadius: 40, offset: const Offset(0, 20))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [_dot(const Color(0xFFFF5F56)), _dot(const Color(0xFFFFBD2E)), _dot(const Color(0xFF27C93F))]),
        const SizedBox(height: 16),
        // On mobile the code scales down to fit instead of wrapping/scrolling
        if (mob)
          FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: code)
        else
          code,
      ]),
    );
  }

  Widget _stats() => LayoutBuilder(builder: (context, box) {
    const items = [
      (100.0, 0, '+', 'Projects shipped'),
      (4.7, 1, '+', 'Years of Flutter'),
      (2.0, 0, '+', 'Years of React Native'),
      (3.0, 0, '+', 'Years of Android (Kotlin)'),
    ];
    final m = isMobile(context);
    final itemW = m ? (box.maxWidth - 40 - 16 - 2) / 2 : null; // 2 per row on mobile
    return Glass(
      width: double.infinity,
      padding: EdgeInsets.all(m ? 20 : 28),
      radius: 24,
      child: Wrap(spacing: m ? 16 : 56, runSpacing: 22, children: [
        for (final i in items)
          SizedBox(
            width: itemW,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: i.$1),
                duration: const Duration(milliseconds: 1600),
                curve: Curves.easeOutCubic,
                builder: (c, v, _) => Text('${v.toStringAsFixed(i.$2)}${i.$3}',
                    style: t(m ? 36 : 48, w: FontWeight.w900, h: 1, c: m ? C.accent : null)),
              ),
              const SizedBox(height: 6),
              Text(i.$4, style: t(13, c: C.muted)),
            ]),
          ),
      ]),
    );
  });

  static const caps = <(IconData, String, String)>[
    (Icons.design_services_outlined, 'Pixel-perfect UI/UX', 'Responsive, polished interfaces built with Flutter.'),
    (Icons.account_tree_outlined, 'Clean architecture', 'MVC and MVVM with modular, maintainable codebases.'),
    (Icons.hub_outlined, 'State management', 'GetX, Provider, Bloc and Riverpod.'),
    (Icons.lock_outline, 'Secure by design', 'REST APIs, encrypted payloads, AES encryption and token-based auth.'),
    (Icons.cloud_off_outlined, 'Offline-first apps', 'SQLite, Hive and SharedPreferences.'),
    (Icons.speed_outlined, 'Performance', 'Efficient widget rendering and memory handling.'),
  ];

  Widget _capsGrid(bool wide) {
    if (!wide) {
      // Mobile: compact list rows with an icon badge
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final e in caps)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Glass(
              delay: caps.indexOf(e) * 60,
              padding: const EdgeInsets.all(14),
              radius: 18,
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: C.accent.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(e.$1, color: C.accent, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(e.$2, style: t(15.5, w: FontWeight.w700)),
                    const SizedBox(height: 3),
                    Text(e.$3, style: t(13.5, c: C.muted, h: 1.45)),
                  ]),
                ),
              ]),
            ),
          ),
      ]);
    }
    return LayoutBuilder(builder: (c, box) {
      final w = (box.maxWidth - 32) / 3;
      return Wrap(spacing: 16, runSpacing: 16, children: [
        for (final e in caps)
          SizedBox(
            width: w,
            child: Glass(
              delay: caps.indexOf(e) % 3 * 120,
              padding: const EdgeInsets.all(22),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(e.$1, color: C.accent),
                const SizedBox(height: 12),
                Text(e.$2, style: t(17, w: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(e.$3, style: t(14, c: C.muted, h: 1.5)),
              ]),
            ),
          ),
      ]);
    });
  }

  Widget _workCard((String, String, String, List<String>) f, {bool fill = false, int delay = 0}) => Glass(
    delay: delay,
    padding: EdgeInsets.all(fill ? 20 : 24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(f.$2, style: t(13, w: FontWeight.w600, c: C.accent)),
      const SizedBox(height: 6),
      Text(f.$1, style: t(fill ? 22 : 24, w: FontWeight.w800, h: 1.2)),
      const SizedBox(height: 10),
      Text(f.$3, style: t(fill ? 14 : 15, c: C.muted, h: 1.5)),
      if (fill) ...[const Spacer(), const SizedBox(height: 12)] else const SizedBox(height: 16),
      Wrap(spacing: 8, runSpacing: 8, children: [for (final s in f.$4) _chip(s)]),
    ]),
  );

  Widget _work(bool wide) {
    if (!wide) {
      // Mobile: swipeable cards
      final cw = MediaQuery.sizeOf(context).width * .82;
      return SizedBox(
        height: 300,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: featured.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (c, i) => SizedBox(
            width: cw,
            child: _workCard(featured[i], fill: true),
          ),
        ),
      );
    }
    return LayoutBuilder(builder: (c, box) {
      final w = (box.maxWidth - 32) / 3;
      return Wrap(spacing: 16, runSpacing: 16, children: [
        for (final f in featured)
          SizedBox(width: w, child: _workCard(f, delay: featured.indexOf(f) * 120)),
      ]);
    });
  }

  // Google Play apps grid
  Widget _play(bool wide) => LayoutBuilder(builder: (c, box) {
    final w = wide ? (box.maxWidth - 32) / 3 : box.maxWidth;
    final m = !wide;
    return Wrap(spacing: 16, runSpacing: m ? 10 : 16, children: [
      for (final a in playApps)
        SizedBox(
          width: w,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => openUrl(a.$2),
            child: Glass(
              delay: playApps.indexOf(a) % 3 * 100,
              padding: EdgeInsets.all(m ? 12 : 16),
              radius: m ? 18 : 20,
              child: Row(children: [
                iconBox(a.$1, m ? 44 : 48),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(a.$1, style: t(m ? 14.5 : 15, w: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text('View on Google Play', style: t(12, w: FontWeight.w600, c: C.accent)),
                  ]),
                ),
                Icon(Icons.open_in_new, size: 16, color: C.muted),
              ]),
            ),
          ),
        ),
    ]);
  });

  Widget _wall(List<String> shown) {
    final m = isMobile(context);
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: C.line));
    Widget catChip(String c) => ChoiceChip(
      label: Text(c),
      selected: cat == c,
      showCheckmark: false,
      selectedColor: C.ink,
      labelStyle: TextStyle(color: cat == c ? C.bg : C.ink),
      onSelected: (_) => setState(() => cat = c),
    );
    // Mobile: 4 icons per row, evenly sized
    final tileW = ((MediaQuery.sizeOf(context).width - 32 - 28 - 2) / 4).floorToDouble();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      TextField(
        onChanged: (v) => setState(() => q = v),
        style: t(15),
        decoration: InputDecoration(
          hintText: 'Search ${allApps.length} projects',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: C.surface.withValues(alpha: .6),
          border: border,
          enabledBorder: border,
        ),
      ),
      const SizedBox(height: 14),
      if (m)
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: cats.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) => catChip(cats[i]),
          ),
        )
      else
        Wrap(spacing: 8, runSpacing: 8, children: [for (final c in cats) catChip(c)]),
      const SizedBox(height: 20),
      Glass(
        width: double.infinity,
        padding: EdgeInsets.all(m ? 14 : 24),
        radius: m ? 22 : 28,
        child: shown.isEmpty
            ? Text('No project found.', style: t(15, c: C.muted))
            : m
                ? Wrap(spacing: 0, runSpacing: 16, children: [
                    for (final a in shown) _AppIcon(a, width: tileW, size: (tileW - 14).clamp(48.0, 64.0)),
                  ])
                : Wrap(spacing: 12, runSpacing: 20, children: [for (final a in shown) _AppIcon(a)]),
      ),
    ]);
  }

  Widget _job(String role, String org, String meta, List<String> pts, {bool last = false}) {
    final m = isMobile(context);
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Column(children: [
          Icon(Icons.circle, size: 12, color: C.accent),
          if (!last) Expanded(child: Container(width: 2, color: C.line)),
        ]),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: last ? 0 : 28),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(role, style: t(m ? 17 : 20, w: FontWeight.w800, h: 1.25)),
              const SizedBox(height: 2),
              Text(org, style: t(14, w: FontWeight.w600, c: C.accent)),
              Text(meta, style: t(13, c: C.muted)),
              const SizedBox(height: 10),
              for (final p in pts) _bullet(p),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _exp() => Glass(
    padding: EdgeInsets.all(isMobile(context) ? 18 : 24),
    radius: 24,
    child: Column(children: [
      _job('Software Developer · Software Engineer', 'Bharuwa Solutions Pvt. Ltd.',
          'Mar 2023 – Present · Haridwar, Uttarakhand · On-site', [
            'Designed and developed scalable mobile applications using Flutter and Dart.',
            'Implemented chat, video/audio calling and live tracking using Socket.IO and Agora.',
            'Delivered 100+ healthcare, retail, ERP and survey projects.',
          ]),
      _job('System Engineer', 'Ultra Tech', 'Jan 2022 – Feb 2023 · Noida, India · Hybrid',
          ['Worked on software development in a hybrid setup.'], last: true),
    ]),
  );

  Widget _contact(bool wide) => Container(
    key: keys['contact'],
    margin: EdgeInsets.only(top: wide ? 80 : 48),
    padding: EdgeInsets.all(wide ? 56 : 22),
    width: double.infinity,
    decoration: BoxDecoration(
      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [C.accent, const Color(0xFF8A4DFF)]),
      borderRadius: BorderRadius.circular(28),
      boxShadow: [BoxShadow(color: C.accent.withValues(alpha: .35), blurRadius: 40, offset: const Offset(0, 20))],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Let's work together.", style: t(wide ? 48 : 30, w: FontWeight.w900, c: Colors.white, h: 1.1)),
      const SizedBox(height: 12),
      Text('Open to Flutter, React Native and API-heavy mobile projects.', style: t(wide ? 16 : 15, c: Colors.white70)),
      const SizedBox(height: 10),
      if (wide)
        Text('$kEmailText  ·  $kPhoneText', style: t(16, w: FontWeight.w600, c: Colors.white))
      else ...[
        Text(kEmailText, style: t(15, w: FontWeight.w600, c: Colors.white)),
        const SizedBox(height: 2),
        Text(kPhoneText, style: t(15, w: FontWeight.w600, c: Colors.white)),
      ],
      const SizedBox(height: 6),
      Text('Based in $kLocation · Hometown: $kHometown', style: t(14, c: Colors.white70)),
      const SizedBox(height: 24),
      if (wide)
        Wrap(spacing: 12, runSpacing: 12, children: [
          _btn('Email me', Icons.mail_outline, kEmail, fg: C.accent, fill: Colors.white),
          _btn('Call', Icons.phone_outlined, kPhone, fg: Colors.white),
          _btn('LinkedIn', Icons.work_outline, kLinkedin, fg: Colors.white),
          _btn('GitHub', Icons.code, kGithub, fg: Colors.white),
          _btn('Instagram', Icons.camera_alt_outlined, kInstagram, fg: Colors.white),
          _btn('Facebook', Icons.facebook, kFacebook, fg: Colors.white),
          _btn('X', Icons.alternate_email, kX, fg: Colors.white),
          _btn('Snapchat', Icons.chat_bubble_outline, kSnapchat, fg: Colors.white),
        ])
      else
        Column(children: [
          Row(children: [
            Expanded(child: _btn('Email me', Icons.mail_outline, kEmail, fg: C.accent, fill: Colors.white, compact: true)),
            const SizedBox(width: 10),
            Expanded(child: _btn('Call', Icons.phone_outlined, kPhone, fg: Colors.white, compact: true)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _btn('LinkedIn', Icons.work_outline, kLinkedin, fg: Colors.white, compact: true)),
            const SizedBox(width: 10),
            Expanded(child: _btn('GitHub', Icons.code, kGithub, fg: Colors.white, compact: true)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _btn('Instagram', Icons.camera_alt_outlined, kInstagram, fg: Colors.white, compact: true)),
            const SizedBox(width: 10),
            Expanded(child: _btn('Facebook', Icons.facebook, kFacebook, fg: Colors.white, compact: true)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _btn('X', Icons.alternate_email, kX, fg: Colors.white, compact: true)),
            const SizedBox(width: 10),
            Expanded(child: _btn('Snapchat', Icons.chat_bubble_outline, kSnapchat, fg: Colors.white, compact: true)),
          ]),
        ]),
    ]),
  );

  Widget _btn(String label, IconData icon, String url,
      {required Color fg, Color? fill, bool compact = false, VoidCallback? onTap}) {
    final i = Icon(icon, size: 18);
    final pad = compact
        ? const EdgeInsets.symmetric(horizontal: 6, vertical: 12)
        : null;
    final tap = onTap ?? () => openUrl(url);
    return fill != null
        ? FilledButton.icon(
        style: FilledButton.styleFrom(backgroundColor: fill, foregroundColor: fg, padding: pad ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
        onPressed: tap, icon: i, label: Text(label))
        : OutlinedButton.icon(
        style: OutlinedButton.styleFrom(foregroundColor: fg, padding: pad, side: BorderSide(color: fg.withValues(alpha: .4))),
        onPressed: tap, icon: i, label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis));
  }

  Widget _bullet(String s) {
    final m = isMobile(context);
    final i = s.indexOf(': ');
    final labelled = m && i > 0 && i < 28;
    final style = t(m ? 14.5 : 15, h: 1.5);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(padding: const EdgeInsets.only(top: 8, right: 12), child: Icon(Icons.circle, size: 6, color: C.accent)),
        Expanded(
          child: labelled
              ? Text.rich(TextSpan(style: style, children: [
                  TextSpan(text: s.substring(0, i + 1), style: const TextStyle(fontWeight: FontWeight.w800)),
                  TextSpan(text: s.substring(i + 1)),
                ]))
              : Text(s, style: style),
        ),
      ]),
    );
  }

  Widget _pill(IconData i, String s, {String? url}) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width - 40),
    child: MouseRegion(
      cursor: url == null ? MouseCursor.defer : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: url == null ? null : () => openUrl(url),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: C.d ? .07 : .55),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white.withValues(alpha: C.d ? .14 : .8)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(i, size: 16, color: C.accent),
                const SizedBox(width: 8),
                Flexible(child: Text(s, style: t(13, w: FontWeight.w600))),
              ]),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _chip(String s) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: C.bg,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: C.line),
    ),
    child: Text(s, style: t(13, w: FontWeight.w600)),
  );
}

class _AppIcon extends StatefulWidget {
  final String name;
  final double width;
  final double size;
  const _AppIcon(this.name, {this.width = 84, this.size = 64});
  @override
  State<_AppIcon> createState() => _AppIconState();
}

class _AppIconState extends State<_AppIcon> {
  bool hover = false;

  void _detail() {
    final n = widget.name;
    showModalBottomSheet(
      context: context,
      backgroundColor: C.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Row(children: [
          iconBox(n, 72),
          const SizedBox(width: 16),
          Expanded(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(n, style: t(24, w: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(catOf(n), style: t(15, w: FontWeight.w600, c: C.accent)),
              const SizedBox(height: 6),
              Text('One of 100+ projects built and shipped by $kName.', style: t(14, c: C.muted)),
            ]),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.name;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: _detail,
        child: SizedBox(
          width: widget.width,
          child: Column(children: [
            AnimatedScale(scale: hover ? 1.12 : 1, duration: const Duration(milliseconds: 150), child: iconBox(n, widget.size)),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Text(n, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: t(11.5, h: 1.2)),
            ),
          ]),
        ),
      ),
    );
  }
}


// ---------- Glassmorphism + animation helpers ----------

/// Frosted-glass card: blur, translucent gradient, soft border, hover lift,
/// and fade/slide-in when it scrolls into view.
class Glass extends StatefulWidget {
  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final double? width;
  final int delay;
  const Glass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.radius = 20,
    this.width,
    this.delay = 0,
  });
  @override
  State<Glass> createState() => _GlassState();
}

class _GlassState extends State<Glass> {
  bool hover = false;
  @override
  Widget build(BuildContext context) {
    final d = C.d;
    final blur = isMobile(context) ? 6.0 : 18.0;
    return Reveal(
      delay: widget.delay,
      child: MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          width: widget.width,
          transform: Matrix4.translationValues(0, hover ? -4 : 0, 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: Container(
                padding: widget.padding,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.radius),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: d ? (hover ? .12 : .08) : (hover ? .8 : .62)),
                      Colors.white.withValues(alpha: d ? .03 : .32),
                    ],
                  ),
                  border: Border.all(
                    color: hover
                        ? C.accent.withValues(alpha: .6)
                        : Colors.white.withValues(alpha: d ? .14 : .75),
                  ),
                ),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Fades and slides its child in the first time it becomes visible on screen.
class Reveal extends StatefulWidget {
  final Widget child;
  final int delay;
  const Reveal({super.key, required this.child, this.delay = 0});
  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool shown = false;
  bool triggered = false;
  final List<ScrollPosition> _positions = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final p in _positions) {
      p.removeListener(_check);
    }
    _positions.clear();
    // Listen to EVERY ancestor scrollable (e.g. page scroll + horizontal list)
    context.visitAncestorElements((e) {
      if (e is StatefulElement && e.state is ScrollableState) {
        final p = (e.state as ScrollableState).position;
        p.addListener(_check);
        _positions.add(p);
      }
      return true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (triggered || !mounted) return;
    final ro = context.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return;
    final y = ro.localToGlobal(Offset.zero).dy;
    if (y < MediaQuery.sizeOf(context).height - 40) {
      triggered = true;
      Future.delayed(Duration(milliseconds: widget.delay), () {
        if (mounted) setState(() => shown = true);
      });
    }
  }

  @override
  void dispose() {
    for (final p in _positions) {
      p.removeListener(_check);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: 1,
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOut,
    child: AnimatedSlide(
      offset: Offset.zero,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      child: widget.child,
    ),
  );
}

/// Slowly drifting colour blobs behind the page (makes the glass visible).
class Aurora extends StatefulWidget {
  const Aurora({super.key});
  @override
  State<Aurora> createState() => _AuroraState();
}

class _AuroraState extends State<Aurora> with SingleTickerProviderStateMixin {
  late final AnimationController c =
  AnimationController(vsync: this, duration: const Duration(seconds: 14))
    ..repeat(reverse: true);

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  Widget blob(Color col, Alignment a, double size) => Align(
    alignment: a,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [
          col.withValues(alpha: C.d ? .20 : .30),
          col.withValues(alpha: 0),
        ]),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedBuilder(
      animation: c,
      builder: (_, __) {
        final v = Curves.easeInOut.transform(c.value);
        final s = MediaQuery.sizeOf(context).width < 600 ? 0.6 : 1.0;
        return Stack(children: [
          blob(const Color(0xFF3A5BFF), Alignment(-1 + v * .6, -.8 + v * .3), 560 * s),
          blob(const Color(0xFFB04DFF), Alignment(1 - v * .5, -.2 + v * .4), 520 * s),
          blob(const Color(0xFF00C2A8), Alignment(-.3 + v * .6, 1 - v * .3), 500 * s),
        ]);
      },
    ),
  );
}
