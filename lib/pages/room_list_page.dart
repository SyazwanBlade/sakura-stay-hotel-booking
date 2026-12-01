import 'package:flutter/material.dart';

import '../data/rooms.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'dashboard_page.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  static const double _minPrice = 5000;
  static const double _maxPrice = 80000;

  double _budget = 50000;
  RoomType _type = RoomType.any;
  final Set<Facility> _wanted = {Facility.wifi, Facility.breakfast};

  /// Which expansion panels are open, per room id.
  final Map<String, Set<int>> _open = {
    'sakura': {0},
  };

  List<Room> get _filtered => rooms
      .where((r) => r.price <= _budget)
      .where((r) => _type == RoomType.any || r.type == _type)
      .where((r) => r.facilities.containsAll(_wanted))
      .toList();

  void _reset() => setState(() {
        _budget = _maxPrice;
        _type = RoomType.any;
        _wanted.clear();
      });

  @override
  Widget build(BuildContext context) {
    final booking = ModalRoute.of(context)?.settings.arguments as BookingInfo?;
    final results = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Available Rooms'),
            Text(
              '客室 · Sakura Ryokan Kyoto',
              style: TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Reset filters',
            onPressed: _reset,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              if (booking != null) ...[
                _stayStrip(booking),
                const SizedBox(height: 14),
              ],
              _filters(),
              const SizedBox(height: 20),
              SectionTitle(
                '${results.length} room${results.length == 1 ? '' : 's'} found',
                trailing: Text(
                  'up to ${formatYen(_budget)}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ),
              const SizedBox(height: 12),
              if (results.isEmpty) _empty(),
              for (final room in results) ...[
                _RoomCard(
                  room: room,
                  open: _open[room.id] ?? const {},
                  onToggle: (i) => setState(() {
                    final set = _open.putIfAbsent(room.id, () => {});
                    set.contains(i) ? set.remove(i) : set.add(i);
                  }),
                ),
                const SizedBox(height: 16),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _stayStrip(BookingInfo b) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.ai,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.event_available, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '${formatDate(b.checkIn)}  →  ${formatDate(b.checkOut)}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            ),
          ),
          Text(
            '${b.nights}N · ${b.guests} guests',
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _filters() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.tune_rounded, color: AppColors.beni),
                SizedBox(width: 8),
                Text('Refine Your Stay', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 16),

            // ---------- Slider: price preference ----------
            Row(
              children: [
                const Text('Max price per night', style: TextStyle(fontWeight: FontWeight.w700)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.sakuraLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    formatYen(_budget),
                    style: const TextStyle(color: AppColors.beni, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            Slider(
              value: _budget,
              min: _minPrice,
              max: _maxPrice,
              divisions: 15,
              label: formatYen(_budget),
              onChanged: (v) => setState(() => _budget = v),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatYen(_minPrice), style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                  Text(formatYen(_maxPrice), style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                ],
              ),
            ),
            const Divider(height: 28, color: AppColors.line),

            // ---------- Radio buttons: room type ----------
            const Text('Room Type', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            RadioGroup<RoomType>(
              groupValue: _type,
              onChanged: (v) => setState(() => _type = v ?? RoomType.any),
              child: Wrap(
                children: [
                  for (final t in RoomType.values)
                    _Option(
                      onTap: () => setState(() => _type = t),
                      control: Radio<RoomType>(value: t),
                      icon: t.icon,
                      label: t.label,
                    ),
                ],
              ),
            ),
            const Divider(height: 28, color: AppColors.line),

            // ---------- Checkboxes: extra facilities ----------
            const Text('Additional Facilities', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Wrap(
              children: [
                for (final f in Facility.values)
                  _Option(
                    onTap: () => setState(() => _toggle(f)),
                    control: Checkbox(
                      value: _wanted.contains(f),
                      onChanged: (_) => setState(() => _toggle(f)),
                    ),
                    icon: f.icon,
                    label: f.label,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _toggle(Facility f) => _wanted.contains(f) ? _wanted.remove(f) : _wanted.add(f);

  Widget _empty() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.search_off_rounded, size: 48, color: AppColors.muted),
            const SizedBox(height: 8),
            const Text('No rooms match your filters', style: TextStyle(fontWeight: FontWeight.w700)),
            TextButton(onPressed: _reset, child: const Text('Reset filters')),
          ],
        ),
      ),
    );
  }
}

/// A compact radio/checkbox option with an icon and label.
class _Option extends StatelessWidget {
  const _Option({
    required this.onTap,
    required this.control,
    required this.icon,
    required this.label,
  });

  final VoidCallback onTap;
  final Widget control;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Row(
          children: [
            control,
            Icon(icon, size: 18, color: AppColors.ai),
            const SizedBox(width: 6),
            Flexible(child: Text(label, style: const TextStyle(fontSize: 14))),
          ],
        ),
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room, required this.open, required this.onToggle});

  final Room room;
  final Set<int> open;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              Image.asset(room.image, height: 180, width: double.infinity, fit: BoxFit.cover),
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.beni,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(room.type.icon, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        room.type.label,
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 16, color: AppColors.kin),
                      Text(
                        room.rating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room.name,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.sumi),
                          ),
                          Text(room.jpName, style: const TextStyle(color: AppColors.muted, fontSize: 12.5)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          formatYen(room.price),
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.beni),
                        ),
                        const Text('/ night', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(room.summary, style: const TextStyle(height: 1.4, color: AppColors.sumi)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    InfoChip(icon: Icons.square_foot, label: '${room.size} m²'),
                    InfoChip(icon: Icons.people_outline, label: '${room.guests} guests'),
                    for (final f in room.facilities)
                      InfoChip(icon: f.icon, label: f.label, color: AppColors.matcha),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ---------- Expansion panels: more room information ----------
          ExpansionPanelList(
            elevation: 0,
            materialGapSize: 0,
            expandedHeaderPadding: EdgeInsets.zero,
            dividerColor: AppColors.line,
            expansionCallback: (i, _) => onToggle(i),
            children: [
              _panel(0, Icons.info_outline, 'Room Details', _details()),
              _panel(1, Icons.room_service_outlined, 'Facilities & Amenities', _facilities()),
              _panel(2, Icons.menu_book_outlined, 'Description & Policies', _description()),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${room.name} selected — booking is not part of this UI demo.')),
              ),
              child: const Text('SELECT ROOM'),
            ),
          ),
        ],
      ),
    );
  }

  ExpansionPanel _panel(int i, IconData icon, String title, Widget body) {
    return ExpansionPanel(
      canTapOnHeader: true,
      isExpanded: open.contains(i),
      backgroundColor: open.contains(i) ? AppColors.sakuraLight : Colors.white,
      headerBuilder: (context, expanded) => ListTile(
        dense: true,
        leading: Icon(icon, color: AppColors.beni),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        child: body,
      ),
    );
  }

  Widget _details() {
    Widget row(String k, String v) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              SizedBox(width: 110, child: Text(k, style: const TextStyle(color: AppColors.muted))),
              Expanded(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w600))),
            ],
          ),
        );
    return Column(
      children: [
        row('Room type', room.type.label),
        row('Size', '${room.size} m²'),
        row('Bedding', room.bed),
        row('Max guests', '${room.guests}'),
        row('View', room.view),
        row('Check-in/out', '15:00 / 11:00'),
      ],
    );
  }

  Widget _facilities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final f in Facility.values)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                Icon(
                  room.facilities.contains(f) ? Icons.check_circle : Icons.cancel_outlined,
                  size: 18,
                  color: room.facilities.contains(f) ? AppColors.matcha : AppColors.muted,
                ),
                const SizedBox(width: 8),
                Text(f.label),
              ],
            ),
          ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final e in room.extras) InfoChip(icon: Icons.auto_awesome, label: e, color: AppColors.kin),
          ],
        ),
      ],
    );
  }

  Widget _description() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(room.description, style: const TextStyle(height: 1.45)),
        const SizedBox(height: 10),
        const Text('• Free cancellation up to 3 days before arrival'),
        const Text('• Please remove shoes before stepping on tatami'),
        const Text('• Quiet hours 22:00 – 07:00'),
      ],
    );
  }
}
