import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'main.dart';

/// add_fabs.ps1 ise true karta hai jab web\resume.pdf maujood ho.
const hasResume = false;

class Fabs extends StatelessWidget {
  final ScrollController sc;
  const Fabs({super.key, required this.sc});

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(bottom: isMobile(context) ? 84 : 8),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
          AnimatedBuilder(
            animation: sc,
            builder: (context, _) {
              if (!sc.hasClients || !sc.position.hasContentDimensions || sc.offset < 400) return const SizedBox.shrink();
              final max = sc.position.maxScrollExtent;
              final done = max > 0 ? (sc.offset / max).clamp(0.0, 1.0) : 0.0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Stack(alignment: Alignment.center, children: [
                  SizedBox(width: 52, height: 52, child: CircularProgressIndicator(value: done, strokeWidth: 3, color: C.accent)),
                  FloatingActionButton.small(
                    heroTag: 'top',
                    tooltip: 'Back to top',
                    shape: const CircleBorder(),
                    backgroundColor: C.surface,
                    foregroundColor: C.ink,
                    onPressed: () => sc.animateTo(0, duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic),
                    child: const Icon(Icons.arrow_upward_rounded),
                  ),
                ]),
              );
            },
          ),
          if (hasResume)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FloatingActionButton.extended(
                heroTag: 'cv',
                backgroundColor: const Color(0xFF6C63FF),
                foregroundColor: Colors.white,
                onPressed: () => openUrl(Uri.base.resolve('resume.pdf').toString()),
                icon: const Icon(Icons.download_rounded),
                label: const Text('Resume'),
              ),
            ),
          FloatingActionButton(
            heroTag: 'wa',
            tooltip: 'Chat on WhatsApp',
            shape: const CircleBorder(),
            backgroundColor: const Color(0xFF25D366),
            foregroundColor: Colors.white,
            onPressed: () => openUrl('https://wa.me/919807237945?text=Hi%20Anurag%2C%20I%20saw%20your%20portfolio.'),
            child: const FaIcon(FontAwesomeIcons.whatsapp, size: 28),
          ),
        ]),
      );
}
