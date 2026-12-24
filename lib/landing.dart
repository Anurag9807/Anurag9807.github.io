import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'main.dart';

const _grad = LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF06B6D4)]);

/// Floating glass app bar. Name yahan nahi, sirf monogram.
class TopBar extends StatelessWidget {
  final bool wide;
  final void Function(String) onGo;
  const TopBar({super.key, required this.wide, required this.onGo});

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(16, 10, 16, wide ? 10 : 6),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1020),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: C.surface.withValues(alpha: .7),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: C.line),
                  ),
                  child: Row(children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => onGo('home'),
                      child: Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(shape: BoxShape.circle, gradient: _grad),
                        child: Text('AP', style: t(14, w: FontWeight.w800, c: Colors.white)),
                      ),
                    ),
                    const Spacer(),
                    if (wide)
                      for (final e in const [('About', 'about'), ('Work', 'work'), ('Apps', 'apps'), ('Experience', 'exp')])
                        TextButton(onPressed: () => onGo(e.$2), child: Text(e.$1, style: t(14, w: FontWeight.w600))),
                    if (wide) const Spacer(),
                    IconButton(
                      tooltip: 'Toggle theme',
                      onPressed: () => darkMode.value = !darkMode.value,
                      icon: Icon(C.d ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: C.ink),
                    ),
                    const SizedBox(width: 6),
                    FilledButton(
                      onPressed: () => onGo('contact'),
                      style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white),
                      child: const Text('Hire me'),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
}

class HeroSection extends StatelessWidget {
  final VoidCallback onContact, onWork;
  const HeroSection({super.key, required this.onContact, required this.onWork});

  Widget _badge(String big, String small) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: deco(),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(big, style: t(22, w: FontWeight.w900, c: C.accent)),
          Text(small, style: t(12, c: C.muted)),
        ]),
      ).animate(onPlay: (c) => c.repeat(reverse: true)).moveY(begin: -5, end: 5, duration: 2200.ms);

  Widget _social(Widget icon, String tip, String url) => IconButton.outlined(
        tooltip: tip,
        onPressed: () => openUrl(url),
        style: IconButton.styleFrom(foregroundColor: C.ink, side: BorderSide(color: C.line), fixedSize: const Size(46, 46)),
        icon: icon,
      );

  @override
  Widget build(BuildContext context) {
    final m = isMobile(context);
    final align = m ? WrapAlignment.center : WrapAlignment.start;
    final ta = m ? TextAlign.center : TextAlign.start;

    final photo = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: m ? 300 : 380),
      child: Stack(clipBehavior: Clip.none, children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            gradient: _grad,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(200), bottom: Radius.circular(32)),
            boxShadow: [BoxShadow(color: const Color(0xFF6C63FF).withValues(alpha: .4), blurRadius: 60, offset: const Offset(0, 20))],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(197), bottom: Radius.circular(29)),
            child: const AspectRatio(aspectRatio: 4 / 5, child: PhotoSlider()),
          ),
        ),
        Positioned(left: -12, bottom: 36, child: _badge('4.7+', 'Years of Flutter')),
        Positioned(right: -12, top: 90, child: _badge('100+', 'Projects')),
      ]),
    ).animate().fadeIn(duration: 700.ms).scaleXY(begin: .94, end: 1, curve: Curves.easeOutCubic);

    final info = Column(crossAxisAlignment: m ? CrossAxisAlignment.center : CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(color: Colors.green.withValues(alpha: .15), borderRadius: BorderRadius.circular(30)),
        child: Text('Open to opportunities', style: t(13, w: FontWeight.w700, c: C.d ? Colors.greenAccent : Colors.green.shade800)),
      ),
      const SizedBox(height: 18),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(kName, style: t(m ? 38 : 56, w: FontWeight.w800, h: 1.1)),
      ),
      const SizedBox(height: 8),
      ShaderMask(
        shaderCallback: (r) => _grad.createShader(r),
        child: Text('Flutter & mobile app developer', textAlign: ta, style: t(m ? 20 : 28, w: FontWeight.w700, c: Colors.white)),
      ),
      const SizedBox(height: 16),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Text(
            'I build production-ready apps for healthcare and enterprise, with Flutter, React Native and Kotlin.',
            textAlign: ta, style: t(m ? 15 : 17, c: C.muted, h: 1.6)),
      ),
      const SizedBox(height: 14),
      InkWell(
        onTap: () => openUrl(kCompanyUrl),
        child: Text(kCompany, textAlign: ta, style: t(14, w: FontWeight.w700)),
      ),
      Text('Haridwar, from Fatehpur (UP)', textAlign: ta, style: t(13, c: C.muted)),
      const SizedBox(height: 24),
      Wrap(alignment: align, spacing: 12, runSpacing: 12, children: [
        FilledButton.icon(
          onPressed: onContact,
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18)),
          icon: const Icon(Icons.send_rounded, size: 18),
          label: const Text('Contact me'),
        ),
        OutlinedButton(
          onPressed: onWork,
          style: OutlinedButton.styleFrom(foregroundColor: C.ink, side: BorderSide(color: C.muted), padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18)),
          child: const Text('View my work'),
        ),
      ]),
      const SizedBox(height: 20),
      Wrap(alignment: align, spacing: 10, runSpacing: 10, children: [
        _social(const FaIcon(FontAwesomeIcons.github, size: 20), 'GitHub', kGithub),
        _social(const FaIcon(FontAwesomeIcons.linkedinIn, size: 20), 'LinkedIn', kLinkedin),
        _social(const FaIcon(FontAwesomeIcons.xTwitter, size: 20), 'X', kX),
        _social(const FaIcon(FontAwesomeIcons.instagram, size: 20), 'Instagram', kInstagram),
        _social(const FaIcon(FontAwesomeIcons.facebookF, size: 20), 'Facebook', kFacebook),
        _social(const FaIcon(FontAwesomeIcons.snapchat, size: 20), 'Snapchat', kSnapchat),
        _social(const Icon(Icons.terminal, size: 22), 'LeetCode', 'https://leetcode.com/u/anurag9807/'),
      ]),
    ]).animate().fadeIn(duration: 600.ms).slideY(begin: .06, end: 0);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: m ? 24 : 56),
      child: m
          ? SizedBox(width: double.infinity, child: Column(children: [photo, const SizedBox(height: 32), info]))
          : Row(children: [
              Expanded(flex: 6, child: info),
              const SizedBox(width: 48),
              Expanded(flex: 5, child: Center(child: photo)),
            ]),
    );
  }
}

/// Dono photos, har 3 second me badalti hain.
class PhotoSlider extends StatefulWidget {
  const PhotoSlider({super.key});
  @override
  State<PhotoSlider> createState() => _PhotoSliderState();
}

class _PhotoSliderState extends State<PhotoSlider> {
  static const photos = ['assets/images/Burgundy_iPhone.png', 'assets/images/my1.png'];
  int i = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 3), (_) => setState(() => i = (i + 1) % photos.length));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // pehle se load, taaki badalte waqt blank na dikhe
    for (final a in photos) {
      precacheImage(AssetImage(a), context);
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 800),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        layoutBuilder: (current, previous) => Stack(fit: StackFit.expand, children: [...previous, if (current != null) current]),
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(position: Tween(begin: const Offset(.15, 0), end: Offset.zero).animate(anim), child: child),
        ),
        child: Image.asset(photos[i], key: ValueKey(i), fit: BoxFit.cover),
      );
}
