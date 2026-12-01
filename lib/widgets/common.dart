import 'package:flutter/material.dart';

import '../theme.dart';

/// 青海波 (seigaiha) — the traditional overlapping-wave pattern.
class SeigaihaPainter extends CustomPainter {
  SeigaihaPainter({
    required this.background,
    required this.stroke,
    this.radius = 22,
  });

  final Color background;
  final Color stroke;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = background;
    final line = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    var row = 0;
    for (double y = 0; y < size.height + radius; y += radius / 2, row++) {
      final shift = row.isOdd ? radius : 0.0;
      for (double x = -radius + shift; x < size.width + radius; x += radius * 2) {
        final c = Offset(x, y);
        canvas.drawCircle(c, radius, fill);
        for (var k = 4; k >= 1; k--) {
          canvas.drawCircle(c, radius * k / 4, line);
        }
      }
    }
  }

  @override
  bool shouldRepaint(SeigaihaPainter old) =>
      old.background != background || old.stroke != stroke;
}

/// Round red crest with a sakura flower — the Sakura Stay logo.
class Crest extends StatelessWidget {
  const Crest({super.key, this.size = 44});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.beni,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Icon(Icons.local_florist, color: Colors.white, size: size * 0.55),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.jp, this.trailing});
  final String title;
  final String? jp;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: 4,
          height: 20,
          margin: const EdgeInsets.only(right: 10, bottom: 2),
          decoration: BoxDecoration(
            color: AppColors.beni,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.sumi,
          ),
        ),
        if (jp != null) ...[
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(jp!, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
          ),
        ],
        const Spacer(),
        ?trailing,
      ],
    );
  }
}

class InfoChip extends StatelessWidget {
  const InfoChip({
    super.key,
    required this.icon,
    required this.label,
    this.color = AppColors.ai,
  });
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';
String formatWeekday(DateTime d) => _weekdays[d.weekday - 1];

String formatYen(num v) {
  final s = v.round().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return '¥$b';
}
