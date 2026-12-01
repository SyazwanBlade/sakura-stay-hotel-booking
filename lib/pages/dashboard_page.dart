import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

class BookingInfo {
  const BookingInfo(this.checkIn, this.checkOut, this.guests);
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  int get nights => checkOut.difference(checkIn).inDays;
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late DateTime _checkIn;
  late DateTime _checkOut;
  int _guests = 2;
  int _banner = 0;
  final _bannerController = PageController();

  static const _banners = [
    (
      image: 'assets/images/banner_fuji.png',
      tag: 'SPRING OFFER',
      title: 'Hanami Season',
      text: '20% off onsen suites during cherry-blossom week',
    ),
    (
      image: 'assets/images/banner_torii.png',
      tag: 'EXPERIENCE',
      title: 'Evening Torii Walk',
      text: 'Guided lantern tour to Fushimi Inari for our guests',
    ),
  ];

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    _checkIn = today.add(const Duration(days: 7));
    _checkOut = today.add(const Duration(days: 10));
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool checkIn}) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: checkIn ? _checkIn : _checkOut,
      firstDate: checkIn ? today : _checkIn.add(const Duration(days: 1)),
      lastDate: today.add(const Duration(days: 365)),
      helpText: checkIn ? 'SELECT CHECK-IN DATE' : 'SELECT CHECK-OUT DATE',
      confirmText: 'CONFIRM',
    );
    if (picked == null) return;
    setState(() {
      if (checkIn) {
        _checkIn = picked;
        if (!_checkOut.isAfter(_checkIn)) {
          _checkOut = _checkIn.add(const Duration(days: 1));
        }
      } else {
        _checkOut = picked;
      }
    });
  }

  void _openRooms() {
    Navigator.pushNamed(
      context,
      '/rooms',
      arguments: BookingInfo(_checkIn, _checkOut, _guests),
    );
  }

  void _comingSoon(String what) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$what — coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = (ModalRoute.of(context)?.settings.arguments as String?) ?? 'Syazwan';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _header(name),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _bannerCarousel(),
                        const SizedBox(height: 20),
                        _hotelInfo(),
                        const SizedBox(height: 24),
                        const SectionTitle('Plan Your Stay', jp: '予約'),
                        const SizedBox(height: 12),
                        _bookingCard(),
                        const SizedBox(height: 24),
                        const SectionTitle('Explore', jp: '探索'),
                        const SizedBox(height: 12),
                        _exploreGrid(),
                        const SizedBox(height: 24),
                        const SectionTitle('Ryokan Amenities', jp: '設備'),
                        const SizedBox(height: 12),
                        _amenities(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (i) {
          if (i == 1) _openRooms();
          if (i == 2) _comingSoon('My bookings');
          if (i == 3) Navigator.pushReplacementNamed(context, '/login');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.king_bed_outlined), label: 'Rooms'),
          BottomNavigationBarItem(icon: Icon(Icons.event_note_outlined), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Log out'),
        ],
      ),
    );
  }

  Widget _header(String name) {
    return CustomPaint(
      painter: SeigaihaPainter(
        background: AppColors.washi,
        stroke: AppColors.sakura.withValues(alpha: 0.55),
        radius: 18,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 12, 18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.beni,
              child: Text(
                name.isEmpty ? '?' : name[0].toUpperCase(),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Konnichiwa, $name!',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.sumi),
                  ),
                  const Text(
                    'こんにちは · Ready for a peaceful stay?',
                    style: TextStyle(color: AppColors.muted, fontSize: 13),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _comingSoon('Notifications'),
              icon: const Badge(
                smallSize: 8,
                backgroundColor: AppColors.beni,
                child: Icon(Icons.notifications_none_rounded, color: AppColors.sumi),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bannerCarousel() {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: SizedBox(
            height: 190,
            child: PageView.builder(
              controller: _bannerController,
              itemCount: _banners.length,
              onPageChanged: (i) => setState(() => _banner = i),
              itemBuilder: (context, i) {
                final b = _banners[i];
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(b.image, fit: BoxFit.cover),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xCC1F1A24), Color(0x001F1A24)],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.kin,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              b.tag,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            b.title,
                            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                          ),
                          SizedBox(
                            width: 220,
                            child: Text(b.text, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            final active = i == _banner;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 22 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: active ? AppColors.beni : AppColors.sakura,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _hotelInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sakura Ryokan Kyoto',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.sumi),
                      ),
                      SizedBox(height: 2),
                      Text('桜旅館 · Traditional Japanese Inn', style: TextStyle(color: AppColors.muted)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.kin.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.star_rounded, color: AppColors.kin, size: 18),
                      SizedBox(width: 3),
                      Text('4.9', style: TextStyle(fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Icon(Icons.location_on_outlined, size: 18, color: AppColors.beni),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '2-14 Kiyomizu, Higashiyama-ku, Kyoto, Japan',
                    style: TextStyle(color: AppColors.muted, fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'A 130-year-old wooden inn steps from Kiyomizu-dera. Sleep on tatami, '
              'bathe in natural hot springs and enjoy seasonal kaiseki cuisine.',
              style: TextStyle(height: 1.45, color: AppColors.sumi),
            ),
            const SizedBox(height: 14),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                InfoChip(icon: Icons.login, label: 'Check-in 15:00'),
                InfoChip(icon: Icons.logout, label: 'Check-out 11:00'),
                InfoChip(icon: Icons.history_edu, label: 'Since 1892', color: AppColors.matcha),
                InfoChip(icon: Icons.reviews_outlined, label: '1,248 reviews', color: AppColors.kin),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingCard() {
    final nights = _checkOut.difference(_checkIn).inDays;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: _DateTile(
                    label: 'CHECK-IN',
                    icon: Icons.flight_land_rounded,
                    date: _checkIn,
                    onTap: () => _pickDate(checkIn: true),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      const Icon(Icons.nights_stay_outlined, color: AppColors.ai, size: 20),
                      Text(
                        '$nights night${nights == 1 ? '' : 's'}',
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.ai),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _DateTile(
                    label: 'CHECK-OUT',
                    icon: Icons.flight_takeoff_rounded,
                    date: _checkOut,
                    onTap: () => _pickDate(checkIn: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.washi,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.people_alt_outlined, color: AppColors.beni),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('Guests', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                  IconButton(
                    onPressed: _guests > 1 ? () => setState(() => _guests--) : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('$_guests', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  IconButton(
                    onPressed: _guests < 6 ? () => setState(() => _guests++) : null,
                    icon: const Icon(Icons.add_circle_outline, color: AppColors.beni),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              onPressed: _openRooms,
              icon: const Icon(Icons.search_rounded),
              label: const Text('CHECK AVAILABILITY'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _exploreGrid() {
    final items = [
      (Icons.king_bed_rounded, 'Rooms', AppColors.beni, _openRooms),
      (Icons.hot_tub_rounded, 'Onsen', AppColors.ai, () => _comingSoon('Onsen booking')),
      (Icons.ramen_dining_rounded, 'Dining', AppColors.matcha, () => _comingSoon('Kaiseki dining')),
      (Icons.temple_buddhist_rounded, 'Tours', AppColors.kin, () => _comingSoon('Temple tours')),
    ];
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.85,
      children: [
        for (final (icon, label, color, onTap) in items)
          Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: AppColors.line),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onTap,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 26),
                  ),
                  const SizedBox(height: 8),
                  Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _amenities() {
    const list = [
      (Icons.wifi, 'Free Wi-Fi'),
      (Icons.hot_tub_outlined, 'Natural Onsen'),
      (Icons.emoji_food_beverage_outlined, 'Tea Ceremony'),
      (Icons.park_outlined, 'Zen Garden'),
      (Icons.checkroom, 'Kimono Rental'),
      (Icons.airport_shuttle_outlined, 'Airport Shuttle'),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (icon, label) in list)
          Chip(
            avatar: Icon(icon, size: 18, color: AppColors.beni),
            label: Text(label),
            backgroundColor: Colors.white,
            side: const BorderSide(color: AppColors.line),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
      ],
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.icon,
    required this.date,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.sakuraLight,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 16, color: AppColors.beni),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AppColors.beni,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                formatDate(date),
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.sumi),
              ),
              Row(
                children: [
                  Text(formatWeekday(date), style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                  const Spacer(),
                  const Icon(Icons.calendar_month_rounded, size: 16, color: AppColors.muted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
