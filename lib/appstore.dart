import 'package:flutter/material.dart';
import 'extras.dart';
import 'main.dart';

const _base = 'https://apps.apple.com/in/app/';

const appStoreApps = <(String, String)>[
  ('iRula', 'irula/id6762336634'),
  ('B-HMS', 'b-hms/id6814366388'),
  ('BForce', 'bforce/id6756304220'),
  ('Seva Service', 'seva-service/id6760542537'),
  ('B-Live Retailer', 'b-live-retailer/id6839076195'),
  ('SD Field Force', 'sd-field-force/id6755154843'),
  ('Sarvodaya Diagnostics', 'sarvodaya-diagnostics/id6753865510'),
  ('Asomi Incubation', 'asomi-incubation/id6789860526'),
  ('Patanjali Order Me', 'patanjali-order-me/id1534170353'),
  ('Mother Dairy', 'mother-dairy/id6450038507'),
];

class AppStoreSection extends StatelessWidget {
  const AppStoreSection({super.key});

  @override
  Widget build(BuildContext context) {
    final m = isMobile(context);
    return Padding(
      padding: EdgeInsets.only(top: m ? 44 : 80),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (m)
          Text('Live on App Store', style: t(22, w: FontWeight.w800))
        else
          SectionTitle('Live on App Store'), // ignore: prefer_const_constructors
        const SizedBox(height: 8),
        Text('iOS apps published on the App Store. Tap any card to open it.', style: t(14, c: C.muted)),
        const SizedBox(height: 16),
        LayoutBuilder(builder: (context, box) {
          final w = m ? box.maxWidth : (box.maxWidth - 32) / 3;
          return Wrap(spacing: 16, runSpacing: m ? 10 : 16, children: [
            for (final a in appStoreApps)
              SizedBox(
                width: w,
                child: Material(
                  color: C.surface,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: C.line)),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => openUrl('$_base${a.$2}'),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(children: [
                        iconBox(a.$1, 46),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(a.$1, maxLines: 2, overflow: TextOverflow.ellipsis, style: t(15, w: FontWeight.w700)),
                            Text('View on App Store', style: t(12, w: FontWeight.w600, c: C.accent)),
                          ]),
                        ),
                        Icon(Icons.apple, size: 20, color: C.muted),
                      ]),
                    ),
                  ),
                ),
              ),
          ]);
        }),
      ]),
    );
  }
}
