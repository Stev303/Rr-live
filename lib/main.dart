import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const RrLiveApp());
}

class RrLiveApp extends StatelessWidget {
  const RrLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rr-live',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF070A12),
        primaryColor: const Color(0xFF38BDF8),
      ),
      home: const RrLiveHomeScreen(),
    );
  }
}

class RrLiveHomeScreen extends StatefulWidget {
  const RrLiveHomeScreen({super.key});

  @override
  State<RrLiveHomeScreen> createState() => _RrLiveHomeScreenState();
}

class _RrLiveHomeScreenState extends State<RrLiveHomeScreen>
    with TickerProviderStateMixin {
  bool _isLightMode = false;
  int _bottomNavIndex = 0;
  String _selectedChip = 'Semua';
  int _coins = 5000;
  int _diamonds = 12500;
  final List<_ActiveGift> _activeGifts = [];
  final math.Random _rng = math.Random();

  final List<String> _subChips = [
    'Semua',
    'New Host',
    '🔥 CHALLENGE',
    'Musik',
    'PK Battle',
  ];

  final List<Map<String, dynamic>> _rooms = [
    {
      'title': '#bigovoice Decemb...',
      'host': 'Nadia_99',
      'viewers': '472',
      'tag': 'Top2',
      'badge': '🎵 Musik',
      'colors': [Color(0xFFEC4899), Color(0xFF1E1B4B)],
    },
    {
      'title': '#Imut ber2',
      'host': 'DindaCantik',
      'viewers': '137',
      'tag': 'New',
      'badge': '✨ Chat',
      'colors': [Color(0xFF3B82F6), Color(0xFF0F172A)],
    },
    {
      'title': 'Video Room',
      'host': 'RizkyPro',
      'viewers': '144',
      'tag': 'Live',
      'badge': '🎵 Musik',
      'colors': [Color(0xFFF59E0B), Color(0xFF1E293B)],
    },
    {
      'title': '#Menyanyi 🎤',
      'host': 'SalsaLive',
      'viewers': '181',
      'tag': 'Hot',
      'badge': '🎤 Karaoke',
      'colors': [Color(0xFF8B5CF6), Color(0xFF090D16)],
    },
    {
      'title': '#bigovoice ★',
      'host': 'Fajar_ID',
      'viewers': '42',
      'tag': 'Live',
      'badge': '🎸 Akustik',
      'colors': [Color(0xFFEF4444), Color(0xFF1E1B4B)],
    },
    {
      'title': 'roompeace ✅',
      'host': 'Ayu_Official',
      'viewers': '146',
      'tag': 'VIP',
      'badge': '💬 Ngobrol',
      'colors': [Color(0xFF10B981), Color(0xFF0F172A)],
    },
    {
      'title': 'Real-time Heat List',
      'host': 'Top Ranking',
      'viewers': '980',
      'tag': 'Rank',
      'badge': '🏆 Peringkat',
      'colors': [Color(0xFFFACC15), Color(0xFF78350F)],
    },
    {
      'title': 'Room Duel ⚔️',
      'host': 'Rina_Live',
      'viewers': '136',
      'tag': 'PK',
      'badge': '⚔️ PK 1v1',
      'colors': [Color(0xFF06B6D4), Color(0xFF1E293B)],
    },
  ];

  void _triggerGift(String emoji, int cost) {
    if (_coins >= cost) {
      setState(() {
        _coins -= cost;
        _diamonds += cost;
      });
    }
    final controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    final sparks = List.generate(22, (i) {
      final angle = (math.pi * 2 * i) / 22;
      final dist = 55.0 + _rng.nextDouble() * 110.0;
      const palette = [
        Color(0xFF38BDF8),
        Color(0xFFF43F5E),
        Color(0xFFFACC15),
        Color(0xFFA855F7),
      ];
      return _Spark(
        dx: math.cos(angle) * dist,
        dy: math.sin(angle) * dist,
        color: palette[i % palette.length],
      );
    });

    final gift = _ActiveGift(
      controller: controller,
      emoji: emoji,
      startX: 110 + _rng.nextDouble() * 180,
      startY: 460 + _rng.nextDouble() * 160,
      sparks: sparks,
    );

    setState(() => _activeGifts.add(gift));
    controller.forward().whenComplete(() {
      if (mounted) setState(() => _activeGifts.remove(gift));
      controller.dispose();
    });
  }

  void _openRoomSheet(Map<String, dynamic> room) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor:
          _isLightMode ? Colors.white : const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color(0xFF38BDF8),
                        child: Text(
                          room['host'][0],
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room['host'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: _isLightMode
                                  ? const Color(0xFF0F172A)
                                  : Colors.white,
                            ),
                          ),
                          Text(
                            '${room['title']} • 👁️ ${room['viewers']}',
                            style: TextStyle(
                              fontSize: 12,
                              color: _isLightMode
                                  ? Colors.black54
                                  : Colors.white60,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Chip(
                    label: Text('🪙 $_coins'),
                    backgroundColor: const Color(0xFF1E293B),
                    labelStyle: const TextStyle(
                        color: Color(0xFFFACC15), fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Kirim Gift Animasi Bergerak:',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: [
                  _giftTile('🌹', 'Mawar', 10),
                  _giftTile('☕', 'Kopi', 30),
                  _giftTile('👑', 'Mahkota', 150),
                  _giftTile('🚀', 'Roket', 300),
                  _giftTile('🏎️', 'Sport Car', 500),
                  _giftTile('🐉', 'Naga', 1000),
                  _giftTile('🏰', 'Kastil', 2000),
                  _giftTile('💎', 'Berlian', 5000),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _giftTile(String emoji, String name, int cost) {
    return InkWell(
      onTap: () => _triggerGift(emoji, cost),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: _isLightMode
              ? const Color(0xFFF1F5F9)
              : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(height: 2),
            Text(name,
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
            Text('🪙 $cost',
                style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFFFACC15),
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (final g in _activeGifts) {
      g.controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor =
        _isLightMode ? const Color(0xFFF8FAFC) : const Color(0xFF070A12);
    final headerBg =
        _isLightMode ? Colors.white : const Color(0xFF0F172A);
    final textColor =
        _isLightMode ? const Color(0xFF0F172A) : Colors.white;

    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        backgroundColor: bgColor,
        body: Stack(
          children: [
            Column(
              children: [
                // Top Bar ala Bigo Live + Switch Tema Hitam/Putih
                Container(
                  padding: const EdgeInsets.only(
                      top: 42, left: 14, right: 14, bottom: 6),
                  color: headerBg,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Rr-LIVE',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'LIVE',
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                          const Spacer(),
                          // Tombol Tema Hitam / Putih
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: _isLightMode
                                  ? const Color(0xFFE2E8F0)
                                  : const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              children: [
                                _themeBtn('🌙 Hitam', !_isLightMode,
                                    () => setState(() => _isLightMode = false)),
                                _themeBtn('☀️ Putih', _isLightMode,
                                    () => setState(() => _isLightMode = true)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          IconButton(
                            icon: Icon(Icons.search, color: textColor),
                            onPressed: () => _triggerGift('🎁', 0),
                          ),
                        ],
                      ),
                      TabBar(
                        isScrollable: true,
                        indicatorColor: const Color(0xFF38BDF8),
                        indicatorWeight: 3,
                        labelColor: textColor,
                        unselectedLabelColor:
                            _isLightMode ? Colors.black45 : Colors.white54,
                        labelStyle: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800),
                        tabs: const [
                          Tab(text: 'Follow'),
                          Tab(text: 'Populer'),
                          Tab(text: 'Fitur'),
                          Tab(text: 'Jelajahi'),
                        ],
                      ),
                    ],
                  ),
                ),

                // Filter Sub-Chips (Semua, New Host, CHALLENGE)
                Container(
                  height: 44,
                  color: bgColor,
                  child: ListView.separated(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    scrollDirection: Axis.horizontal,
                    itemCount: _subChips.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, idx) {
                      final label = _subChips[idx];
                      final active = _selectedChip == label;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedChip = label),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 5),
                          decoration: BoxDecoration(
                            color: active
                                ? const Color(0xFF38BDF8)
                                : (_isLightMode
                                    ? const Color(0xFFE2E8F0)
                                    : const Color(0xFF1E293B)),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: active ? Colors.black : textColor,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Grid Kartu Room Live 2 Kolom
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(10, 4, 10, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.78,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: _rooms.length,
                    itemBuilder: (context, index) {
                      final room = _rooms[index];
                      final gradColors = room['colors'] as List<Color>;
                      return GestureDetector(
                        onTap: () => _openRoomSheet(room),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: LinearGradient(
                              colors: gradColors,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: CircleAvatar(
                                  radius: 32,
                                  backgroundColor: Colors.white24,
                                  child: Text(
                                    room['host'][0],
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              // Badge Kiri Atas
                              Positioned(
                                top: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    room['badge'],
                                    style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                              // Jumlah Penonton Kanan Atas
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.person,
                                          size: 11, color: Colors.white),
                                      const SizedBox(width: 2),
                                      Text(
                                        room['viewers'],
                                        style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // Judul & Host Bawah
                              Positioned(
                                left: 8,
                                right: 8,
                                bottom: 8,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF59E0B),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        room['tag'],
                                        style: const TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.black),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      room['title'],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // Layer Animasi Gift Bergerak & Partikel
            IgnorePointer(
              child: Stack(
                children: _activeGifts.map((gift) {
                  return AnimatedBuilder(
                    animation: gift.controller,
                    builder: (context, _) {
                      final t = gift.controller.value;
                      final ease = Curves.easeOutCubic.transform(t);
                      final curY = gift.startY - (ease * 280);
                      final scale = t < 0.2
                          ? (0.4 + (t / 0.2) * 0.85)
                          : (1.25 - ((t - 0.2) / 0.8) * 0.35);
                      final opacity =
                          t > 0.78 ? (1.0 - (t - 0.78) / 0.22) : 1.0;

                      return Stack(
                        children: [
                          if (t < 0.55)
                            ...gift.sparks.map((sp) {
                              final st = (t / 0.55).clamp(0.0, 1.0);
                              final alpha =
                                  ((1.0 - st) * 255).round().clamp(0, 255);
                              return Positioned(
                                left: gift.startX + sp.dx * st,
                                top: gift.startY + sp.dy * st,
                                child: CircleAvatar(
                                  radius: 4,
                                  backgroundColor: sp.color.withAlpha(alpha),
                                ),
                              );
                            }),
                          Positioned(
                            left: gift.startX - 32,
                            top: curY,
                            child: Opacity(
                              opacity: opacity.clamp(0.0, 1.0),
                              child: Transform.scale(
                                scale: scale,
                                child: Text(
                                  gift.emoji,
                                  style: const TextStyle(
                                      fontSize: 64,
                                      decoration: TextDecoration.none),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFF38BDF8),
          onPressed: () => _openRoomSheet(_rooms[0]),
          child: const Icon(Icons.videocam, color: Colors.black, size: 28),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _bottomNavIndex,
          onTap: (idx) => setState(() => _bottomNavIndex = idx),
          backgroundColor: headerBg,
          selectedItemColor: const Color(0xFF38BDF8),
          unselectedItemColor:
              _isLightMode ? Colors.black54 : Colors.white54,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'Live'),
            BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Party'),
            BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline), label: 'Obrolan'),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_outline), label: 'Aku'),
          ],
        ),
      ),
    );
  }

  Widget _themeBtn(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF38BDF8) : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: active
                ? Colors.black
                : (_isLightMode ? Colors.black87 : Colors.white70),
          ),
        ),
      ),
    );
  }
}

class _ActiveGift {
  final AnimationController controller;
  final String emoji;
  final double startX;
  final double startY;
  final List<_Spark> sparks;

  _ActiveGift({
    required this.controller,
    required this.emoji,
    required this.startX,
    required this.startY,
    required this.sparks,
  });
}

class _Spark {
  final double dx;
  final double dy;
  final Color color;

  _Spark({required this.dx, required this.dy, required this.color});
}
