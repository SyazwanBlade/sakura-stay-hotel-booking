import 'package:flutter/material.dart';

import '../theme.dart';
import 'common.dart';

/// Shared layout for the Login and Signup pages: an illustrated hero
/// header with the form below (phone) or beside it (wide screens).
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.image,
    required this.kanji,
    required this.kanjiMeaning,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String image;
  final String kanji;
  final String kanjiMeaning;
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.sumi,
          ),
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 14.5)),
        const SizedBox(height: 24),
        child,
      ],
    );

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth >= 900) {
            return Row(
              children: [
                Expanded(child: _Hero(image: image, kanji: kanji, meaning: kanjiMeaning)),
                SizedBox(
                  width: 520,
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(48),
                      child: form,
                    ),
                  ),
                ),
              ],
            );
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 270,
                  child: _Hero(image: image, kanji: kanji, meaning: kanjiMeaning),
                ),
                Transform.translate(
                  offset: const Offset(0, -28),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 8),
                    decoration: const BoxDecoration(
                      color: AppColors.washi,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: form,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.image, required this.kanji, required this.meaning});
  final String image;
  final String kanji;
  final String meaning;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x77000000), Color(0x00000000), Color(0xAA1F1A24)],
              stops: [0, 0.45, 1],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 44),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Crest(size: 40),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SAKURA STAY',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 3,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          '桜旅館 · Kyoto',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  kanji,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 4,
                    shadows: [Shadow(color: Colors.black45, blurRadius: 8)],
                  ),
                ),
                Text(
                  meaning,
                  style: const TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// "or continue with" divider + social sign-in buttons (UI only).
class SocialRow extends StatelessWidget {
  const SocialRow({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    Widget button(IconData icon, String text) => Expanded(
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                children: [
                  Icon(icon, size: 22),
                  const SizedBox(width: 6),
                  Text(text),
                ],
              ),
            ),
          ),
        );

    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(color: AppColors.line)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
            ),
            const Expanded(child: Divider(color: AppColors.line)),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            button(Icons.g_mobiledata, 'Google'),
            const SizedBox(width: 12),
            button(Icons.apple, 'Apple'),
            const SizedBox(width: 12),
            button(Icons.facebook, 'Facebook'),
          ],
        ),
      ],
    );
  }
}
