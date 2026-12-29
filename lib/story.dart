import 'package:flutter/material.dart';
import 'appstore.dart';
import 'extras.dart';
import 'main.dart';

// Sirf tab true karo jab ye kaam aapne sach me kiya ho
const didPayments = false;
const didApprovals = false;

const _grad = LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF06B6D4)]);

/// Scroll par slide + parallax. Content kabhi poora gayab nahi hota.
class ScrollFx extends StatefulWidget {
  final Widget Function(double parallax) builder;
  const ScrollFx({super.key, required this.builder});
  @override
  State<ScrollFx> createState() => _ScrollFxState();
}

class _ScrollFxState extends State<ScrollFx> {
  ScrollPosition? pos;
  final v = ValueNotifier<(double, double)>((0, 0));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    pos?.removeListener(_update);
    pos = Scrollable.maybeOf(context)?.position;
    pos?.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  void _update() {
    if (!mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final h = MediaQuery.sizeOf(context).height;
    final y = box.localToGlobal(Offset.zero).dy;
    v.value = (((y - h * .65) / (h * .35)).clamp(0.0, 1.0), ((y - h * .3) * .08).clamp(-30.0, 30.0));
  }

  @override
  void dispose() {
    pos?.removeListener(_update);
    v.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<(double, double)>(
        valueListenable: v,
        builder: (_, s, __) => Transform.translate(
          offset: Offset(0, s.$1 * 50),
          child: Opacity(opacity: 1 - s.$1 * .5, child: widget.builder(s.$2)),
        ),
      );
}

class Story extends StatelessWidget {
  final void Function(String) go;
  final Map<String, GlobalKey> keys;
  const Story({super.key, required this.go, required this.keys});

  Widget _title(String s) => Padding(
        padding: const EdgeInsets.only(top: 72, bottom: 8),
        child: SectionTitle(s),
      );

  Widget _grid(double width, int cols, List<Widget> kids) => Wrap(spacing: 16, runSpacing: 16, children: [
        for (final k in kids) SizedBox(width: (width - 16 * (cols - 1)) / cols, child: k),
      ]);

  Widget _box(Widget child) => Container(padding: const EdgeInsets.all(20), decoration: deco(), child: child);

  @override
  Widget build(BuildContext context) {
    final m = isMobile(context);
    final stats = [
      ('100+', 'projects delivered'),
      ('${playApps.length}', 'apps on Google Play'),
      ('${appStoreApps.length}', 'apps on App Store'),
      ('4.7+', 'years of Flutter'),
    ];
    final solved = [
      (Icons.location_on_rounded, 'Live location tracking', 'Real-time tracking for field and ambulance teams.'),
      (Icons.video_call_rounded, 'Chat, audio and video calls', 'Built with Socket.IO and Agora.'),
      (Icons.cloud_off_rounded, 'Offline-first data', 'Apps that keep working on weak networks.'),
      (Icons.lock_rounded, 'Secure APIs', 'AES encryption, encrypted payloads and token auth.'),
      (Icons.point_of_sale_rounded, 'Retail and POS', 'Billing and retailer apps for cooperative clients.'),
      (Icons.inventory_2_rounded, 'ERP and warehouse', 'Inventory, asset and maintenance workflows.'),
      if (didPayments) (Icons.payments_rounded, 'Payment gateways', 'Online payments inside mobile apps.'),
      if (didApprovals) (Icons.approval_rounded, 'Approval systems', 'Multi-step request and approval flows.'),
    ];
    final products = [
      ('bhms', 'B-HMS', 'Healthcare', 'Hospital management that brings patient and service workflows into one app.', Icons.local_hospital_rounded),
      ('ambulance', 'Ambulance Management', 'Emergency services', 'Request, assign and manage ambulances quickly.', Icons.emergency_rounded),
      ('pos', 'B-POS Retail Suite', 'Retail', 'Point-of-sale and retailer apps used by multiple clients.', Icons.storefront_rounded),
      ('sarvodaya', 'Sarvodaya apps', 'Diagnostics', 'Diagnostics, Fleet, Phlebo and 360 apps, live on Google Play.', Icons.biotech_rounded),
    ];
    final career = [
      ('Mar 2023 to now', 'Software Developer, Bharuwa Solutions', 'Flutter apps for healthcare, retail, ERP and surveys.'),
      ('Jan 2022 to Feb 2023', 'System Engineer, Ultra Tech', 'Software development in a hybrid setup, Noida.'),
    ];

    Widget product(int i) {
      final p = products[i];
      final art = ScrollFx(
        builder: (dy) => Container(
          height: m ? 220 : 320,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(gradient: _grad, borderRadius: BorderRadius.circular(28)),
          child: Transform.translate(
            offset: Offset(0, dy),
            child: Image.asset('assets/images/showcase/${p.$1}.png',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Center(child: Icon(p.$5, size: 110, color: Colors.white))),
          ),
        ),
      );
      final text = Padding(
        padding: EdgeInsets.all(m ? 8 : 32),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(p.$3, style: t(14, w: FontWeight.w700, c: C.accent)),
          Text(p.$2, style: t(m ? 24 : 34, w: FontWeight.w800, h: 1.2)),
          const SizedBox(height: 10),
          Text(p.$4, style: t(16, c: C.muted, h: 1.6)),
        ]),
      );
      return Padding(
        padding: const EdgeInsets.only(top: 32),
        child: m
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [art, const SizedBox(height: 8), text])
            : Row(children: i.isEven
                ? [Expanded(child: art), Expanded(child: text)]
                : [Expanded(child: text), Expanded(child: art)]),
      );
    }

    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      return Column(children: [
        // 1. Aap kya karte ho
        Padding(
          padding: EdgeInsets.only(top: m ? 40 : 100, bottom: 32),
          child: Column(children: [
            Text('I build mobile apps that run real operations.', textAlign: TextAlign.center, style: t(m ? 36 : 64, w: FontWeight.w800, h: 1.1)),
            const SizedBox(height: 16),
            Text('$kName, Flutter developer for healthcare, retail and enterprise teams.', textAlign: TextAlign.center, style: t(m ? 15 : 19, c: C.muted)),
            const SizedBox(height: 24),
            Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
              FilledButton(onPressed: () => go('work'), child: const Text('See my work')),
              OutlinedButton(onPressed: () => go('contact'), child: const Text('Contact me')),
            ]),
          ]),
        ),
        // 2. Credibility
        _grid(w, m ? 2 : 4, [
          for (final s in stats)
            _box(Column(children: [
              Text(s.$1, style: t(36, w: FontWeight.w900, c: C.accent)),
              Text(s.$2, textAlign: TextAlign.center, style: t(13, c: C.muted)),
            ])),
        ]),
        // 3. Solutions
        _title('Problems I have solved'),
        ScrollFx(
          builder: (_) => _grid(w, m ? 1 : 3, [
            for (final s in solved)
              _box(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(s.$1, color: C.accent, size: 30),
                const SizedBox(height: 10),
                Text(s.$2, style: t(17, w: FontWeight.w800)),
                Text(s.$3, style: t(14, c: C.muted)),
              ])),
          ]),
        ),
        // 4. Product showcase
        KeyedSubtree(key: keys['work'], child: _title('Product showcase')),
        for (var i = 0; i < products.length; i++) product(i),
        // 5. Career
        KeyedSubtree(key: keys['exp'], child: _title('Experience and career')),
        for (final j in career)
          ScrollFx(
            builder: (_) => Padding(
              padding: const EdgeInsets.only(top: 16),
              child: SizedBox(
                width: double.infinity,
                child: _box(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(j.$1, style: t(13, w: FontWeight.w700, c: C.accent)),
                  Text(j.$2, style: t(19, w: FontWeight.w800)),
                  Text(j.$3, style: t(14, c: C.muted)),
                ])),
              ),
            ),
          ),
      ]);
    });
  }
}

/// Intro aur photo, kaam ke baad.
class AboutMe extends StatelessWidget {
  const AboutMe({super.key});
  @override
  Widget build(BuildContext context) {
    final m = isMobile(context);
    final photo = ScrollFx(
      builder: (_) => ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.asset('assets/images/my1.png', width: m ? 260 : 340, height: m ? 260 : 340, fit: BoxFit.cover),
      ),
    );
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Hi, I am Anurag.', style: t(m ? 28 : 38, w: FontWeight.w800)),
      const SizedBox(height: 12),
      Text('I work at $kCompany in Haridwar and come from $kHometown. I like turning complex app ideas into clean, simple screens.', style: t(16, c: C.muted, h: 1.6)),
    ]);
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: m
          ? Column(children: [photo, const SizedBox(height: 24), text])
          : Row(children: [photo, const SizedBox(width: 48), Expanded(child: text)]),
    );
  }
}
