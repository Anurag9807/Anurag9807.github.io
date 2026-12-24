import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'main.dart';

const _grad = LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF06B6D4)]);

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        child: Column(children: [
          Text(text, textAlign: TextAlign.center, style: t(34, w: FontWeight.w800)),
          const SizedBox(height: 8),
          Container(width: 64, height: 4, decoration: const BoxDecoration(gradient: _grad)),
          const SizedBox(height: 12),
        ]),
      );
}

class Portrait extends StatelessWidget {
  const Portrait({super.key});
  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              gradient: _grad,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [BoxShadow(color: C.accent.withValues(alpha: .35), blurRadius: 40, offset: const Offset(0, 18))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: AspectRatio(
                aspectRatio: 3 / 4,
                child: Image.asset('assets/images/mirror-2.jpg', fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      );
}

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});
  @override
  State<ContactSection> createState() => _ContactState();
}

class _ContactState extends State<ContactSection> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController(), email = TextEditingController(), msg = TextEditingController();
  bool sending = false;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    msg.dispose();
    super.dispose();
  }

  void toast(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> send() async {
    if (!form.currentState!.validate()) return;
    setState(() => sending = true);
    var ok = false;
    try {
      final r = await http.post(
        Uri.parse('https://api.web3forms.com/submit'),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
        body: jsonEncode({
          'access_key': '3bad293a-c333-4e07-826b-fa415ebba0e6',
          'name': name.text.trim(),
          'email': email.text.trim(),
          'message': msg.text.trim(),
          'subject': 'Portfolio message from ${name.text.trim()}',
        }),
      ).timeout(const Duration(seconds: 20));
      ok = r.statusCode == 200 && jsonDecode(r.body)['success'].toString() == 'true';
    } catch (_) {
      ok = false;
    }
    if (!mounted) return;
    setState(() => sending = false);
    if (ok) {
      form.currentState!.reset();
      name.clear();
      email.clear();
      msg.clear();
    }
    toast(ok ? 'Message sent. Thank you!' : 'Could not send. Please email $kEmailText');
  }

  Widget field(String label, String hint, TextEditingController c, {int lines = 1, bool isEmail = false}) {
    OutlineInputBorder b(Color col) => OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: col));
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: t(14, w: FontWeight.w700)),
        const SizedBox(height: 8),
        TextFormField(
          controller: c,
          maxLines: lines,
          style: t(15),
          keyboardType: isEmail ? TextInputType.emailAddress : null,
          validator: (v) {
            final s = (v ?? '').trim();
            if (s.isEmpty) return 'This field is required';
            if (isEmail && !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s)) return 'Enter a valid email';
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: t(15, c: C.muted),
            enabledBorder: b(C.muted.withValues(alpha: .5)),
            focusedBorder: b(C.accent),
            errorBorder: b(Colors.redAccent),
            focusedErrorBorder: b(Colors.redAccent),
          ),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = isMobile(context);
    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Let's discuss something great.", style: t(24, w: FontWeight.w800)),
      const SizedBox(height: 14),
      Text('Open to Flutter, React Native and API-heavy mobile projects. Send me an email or find me on social channels.', style: t(16, c: C.muted, h: 1.6)),
      const SizedBox(height: 24),
      Container(
        decoration: deco(),
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Icon(Icons.mail_outline, color: C.accent),
          const SizedBox(width: 12),
          Expanded(child: Text(kEmailText, style: t(14, w: FontWeight.w700))),
          IconButton(
            tooltip: 'Copy email',
            icon: Icon(Icons.copy, size: 18, color: C.muted),
            onPressed: () async {
              await Clipboard.setData(const ClipboardData(text: kEmailText));
              if (mounted) toast('Email copied');
            },
          ),
        ]),
      ),
      const SizedBox(height: 20),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final s in const [('GitHub', kGithub), ('LinkedIn', kLinkedin), ('X', kX), ('Instagram', kInstagram), ('Facebook', kFacebook), ('Snapchat', kSnapchat), ('LeetCode', 'https://leetcode.com/u/anurag9807/'), ('Call', kPhone)])
          OutlinedButton(onPressed: () => openUrl(s.$2), child: Text(s.$1)),
      ]),
    ]);
    final box = Container(
      decoration: deco(),
      padding: EdgeInsets.all(m ? 18 : 32),
      child: Form(
        key: form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          field('Full name', 'Enter your name', name),
          field('Email address', 'Enter your email', email, isEmail: true),
          field('Message', 'Type your message here...', msg, lines: 5),
          FilledButton.icon(
            onPressed: sending ? null : send,
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6C63FF), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 18)),
            icon: const Icon(Icons.send_outlined, size: 18),
            label: Text(sending ? 'Sending...' : 'Send message'),
          ),
        ]),
      ),
    );
    return Padding(
      padding: EdgeInsets.only(top: m ? 48 : 80),
      child: Column(children: [
        SectionTitle('Contact me'), // ignore: prefer_const_constructors
        const SizedBox(height: 20),
        if (m) ...[info, const SizedBox(height: 24), box]
        else Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 4, child: info),
          const SizedBox(width: 40),
          Expanded(flex: 6, child: box),
        ]),
      ]),
    );
  }
}
