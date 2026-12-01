import 'package:flutter/material.dart';

enum RoomType {
  any('All Types', Icons.apps),
  washitsu('Washitsu', Icons.grid_view),
  wayo('Wa-Yo Hybrid', Icons.bed_outlined),
  suite('Onsen Suite', Icons.hot_tub),
  capsule('Capsule Pod', Icons.single_bed_outlined);

  const RoomType(this.label, this.icon);
  final String label;
  final IconData icon;
}

enum Facility {
  wifi('Wi-Fi', Icons.wifi),
  breakfast('Kaiseki Breakfast', Icons.free_breakfast_outlined),
  parking('Parking', Icons.local_parking),
  pool('Onsen / Pool', Icons.pool),
  kimono('Kimono Rental', Icons.checkroom);

  const Facility(this.label, this.icon);
  final String label;
  final IconData icon;
}

class Room {
  const Room({
    required this.id,
    required this.name,
    required this.jpName,
    required this.type,
    required this.price,
    required this.image,
    required this.summary,
    required this.description,
    required this.size,
    required this.guests,
    required this.bed,
    required this.view,
    required this.rating,
    required this.facilities,
    required this.extras,
  });

  final String id;
  final String name;
  final String jpName;
  final RoomType type;
  final int price; // JPY per night
  final String image;
  final String summary;
  final String description;
  final int size; // m²
  final int guests;
  final String bed;
  final String view;
  final double rating;
  final Set<Facility> facilities;
  final List<String> extras;
}

const rooms = <Room>[
  Room(
    id: 'sakura',
    name: 'Sakura Washitsu',
    jpName: '桜の間 · Sakura-no-ma',
    type: RoomType.washitsu,
    price: 18500,
    image: 'assets/images/room_washitsu.png',
    summary: 'Classic tatami room with shoji screens and a low chabudai tea table.',
    description:
        'A traditional Japanese room laid with fresh igusa tatami. Sliding shoji screens '
        'soften the morning light, and green tea with wagashi sweets is served on arrival. '
        'Futon bedding is prepared by your nakai-san each evening.',
    size: 28,
    guests: 2,
    bed: '2 × Futon',
    view: 'Inner courtyard',
    rating: 4.8,
    facilities: {Facility.wifi, Facility.breakfast, Facility.kimono},
    extras: ['Green tea set', 'Yukata robes', 'Air purifier'],
  ),
  Room(
    id: 'tsuki',
    name: 'Tsuki Futon Twin',
    jpName: '月の間 · Tsuki-no-ma',
    type: RoomType.washitsu,
    price: 14800,
    image: 'assets/images/room_futon.png',
    summary: 'Cosy twin futon room lit by a red chōchin lantern — perfect for two.',
    description:
        'An intimate washitsu with hand-stitched sakura futon covers and a glowing paper '
        'lantern. Ideal for couples and friends exploring Gion and Kiyomizu-dera on foot.',
    size: 22,
    guests: 2,
    bed: '2 × Futon',
    view: 'Bamboo grove',
    rating: 4.6,
    facilities: {Facility.wifi, Facility.breakfast, Facility.parking},
    extras: ['Paper lantern', 'Tea kettle', 'Safe box'],
  ),
  Room(
    id: 'niwa',
    name: 'Niwa Zen Garden Deluxe',
    jpName: '庭の間 · Niwa-no-ma',
    type: RoomType.wayo,
    price: 26000,
    image: 'assets/images/room_garden.png',
    summary: 'Wa-Yo hybrid room opening onto a private moss and cherry-tree garden.',
    description:
        'Combines Western beds with a tatami lounge corner. Floor-to-ceiling shoji panels '
        'slide open to a private karesansui garden with a blooming cherry tree in spring.',
    size: 36,
    guests: 3,
    bed: '1 King + 1 Futon',
    view: 'Private Zen garden',
    rating: 4.9,
    facilities: {Facility.wifi, Facility.breakfast, Facility.parking, Facility.kimono},
    extras: ['Garden veranda', 'Nespresso & matcha bar', 'Rain shower'],
  ),
  Room(
    id: 'yu',
    name: 'Yu Private Onsen Suite',
    jpName: '湯の間 · Yu-no-ma',
    type: RoomType.suite,
    price: 48000,
    image: 'assets/images/room_onsen.png',
    summary: 'Suite with its own natural hot-spring bath, open 24 hours.',
    description:
        'Soak in mineral-rich spring water in your own stone rotenburo. Includes a '
        'multi-course kaiseki dinner served in-room and a late 12:00 check-out.',
    size: 52,
    guests: 4,
    bed: '2 Queen + Futon',
    view: 'Higashiyama hills',
    rating: 5.0,
    facilities: {Facility.wifi, Facility.breakfast, Facility.parking, Facility.pool, Facility.kimono},
    extras: ['Private rotenburo', 'In-room kaiseki dinner', 'Late check-out'],
  ),
  Room(
    id: 'fuji',
    name: 'Imperial Fuji Suite',
    jpName: '富士の間 · Fuji-no-ma',
    type: RoomType.suite,
    price: 72000,
    image: 'assets/images/room_suite.png',
    summary: 'Our grandest suite with a tokonoma alcove, calligraphy and butler service.',
    description:
        'Lacquered beni-red walls, an antique hanging scroll in the tokonoma, and a '
        'private tea-ceremony room. A personal butler arranges tours, rickshaws and dining.',
    size: 85,
    guests: 4,
    bed: '2 King',
    view: 'Kyoto skyline & Yasaka pagoda',
    rating: 5.0,
    facilities: {Facility.wifi, Facility.breakfast, Facility.parking, Facility.pool, Facility.kimono},
    extras: ['Butler service', 'Tea-ceremony room', 'Airport transfer'],
  ),
  Room(
    id: 'hako',
    name: 'Hako Capsule Pod',
    jpName: '箱の間 · Hako-no-ma',
    type: RoomType.capsule,
    price: 5200,
    image: 'assets/images/room_capsule.png',
    summary: 'Smart, budget-friendly sleeping pod for solo travellers.',
    description:
        'A sleek capsule with mood lighting, USB charging and a privacy curtain. Shared '
        'sentō baths and a lounge with free matcha are just down the hall.',
    size: 4,
    guests: 1,
    bed: '1 Single',
    view: 'None (pod)',
    rating: 4.4,
    facilities: {Facility.wifi},
    extras: ['Locker', 'USB charging', 'Shared sentō bath'],
  ),
];
