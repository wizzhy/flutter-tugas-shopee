import 'dart:async';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentBannerIndex = 0;
  final PageController _bannerController = PageController();
  late Timer _bannerTimer;
  int _currentNavIndex = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'GRATIS ONGKIR XTRA',
      'subtitle': 'Semua Toko & Cashback Kilat s/d 100%',
      'color1': const Color(0xFFF97316),
      'color2': const Color(0xFFEA580C),
      'tag': 'Promo Hari Ini'
    },
    {
      'title': 'SUPER BRAND DAY',
      'subtitle': 'Diskon s/d 90% + Voucher Ekstra 50RB',
      'color1': const Color(0xFFDC2626),
      'color2': const Color(0xFFB91C1C),
      'tag': 'Brand Terlaris'
    },
    {
      'title': 'SHOPEE LIVE BOOM',
      'subtitle': 'Diskon Murah Lebay Setiap Jam 8 Malam',
      'color1': const Color(0xFF0EA5E9),
      'color2': const Color(0xFF0284C7),
      'tag': 'Live Streaming'
    },
  ];

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Shopee Mall', 'icon': Icons.storefront, 'color': const Color(0xFFEF4444)},
    {'name': 'Pulsa & Tagihan', 'icon': Icons.phone_iphone, 'color': const Color(0xFF3B82F6)},
    {'name': 'Shopee Food', 'icon': Icons.fastfood, 'color': const Color(0xFFF97316)},
    {'name': 'Murah Lebay', 'icon': Icons.local_offer, 'color': const Color(0xFFEC4899)},
    {'name': 'Gratis Ongkir', 'icon': Icons.local_shipping, 'color': const Color(0xFF10B981)},
    {'name': 'Flash Sale', 'icon': Icons.flash_on, 'color': const Color(0xFFFBBF24)},
    {'name': 'Elektronik', 'icon': Icons.devices, 'color': const Color(0xFF8B5CF6)},
    {'name': 'Lihat Semua', 'icon': Icons.grid_view, 'color': Colors.grey},
  ];

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Kaos Polos Cotton Combed 30s Premium Unisex',
      'price': 29990,
      'originalPrice': 60000,
      'discount': 50,
      'sold': '4.8RB',
      'location': 'Jakarta Barat',
      'imageIcon': Icons.checkroom_rounded,
      'imageBg': const Color(0xFFFEE2E2),
      'imageColor': const Color(0xFFEF4444),
      'freeShipping': true,
    },
    {
      'name': 'Wireless Bluetooth Earphone TWS Bass HD Sound',
      'price': 125000,
      'originalPrice': 250000,
      'discount': 50,
      'sold': '1.2RB',
      'location': 'Kota Surabaya',
      'imageIcon': Icons.headphones_rounded,
      'imageBg': const Color(0xFFE0F2FE),
      'imageColor': const Color(0xFF0284C7),
      'freeShipping': true,
    },
    {
      'name': 'Smartwatch Sport GPS Water Resistant Heartrate',
      'price': 349000,
      'originalPrice': 700000,
      'discount': 50,
      'sold': '890',
      'location': 'Tangerang',
      'imageIcon': Icons.watch_rounded,
      'imageBg': const Color(0xFFEDE9FE),
      'imageColor': const Color(0xFF8B5CF6),
      'freeShipping': false,
    },
    {
      'name': 'Sepatu Sneakers Kasual Pria Canvas Breathable',
      'price': 189000,
      'originalPrice': 300000,
      'discount': 37,
      'sold': '2.5RB',
      'location': 'Bandung',
      'imageIcon': Icons.directions_run_rounded,
      'imageBg': const Color(0xFFFEF3C7),
      'imageColor': const Color(0xFFD97706),
      'freeShipping': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_bannerController.hasClients) {
        int nextPage = _currentBannerIndex + 1;
        if (nextPage >= _banners.length) {
          nextPage = 0;
        }
        _bannerController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: true,
              backgroundColor: const Color(0xFFEE4D2D),
              elevation: 0,
              expandedHeight: 65,
              toolbarHeight: 65,
              flexibleSpace: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: TextField(
                          readOnly: true,
                          decoration: InputDecoration(
                            hintText: 'Cari di Shopee...',
                            hintStyle: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 14,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey[600],
                              size: 20,
                            ),
                            suffixIcon: Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.grey[600],
                              size: 20,
                            ),
                            contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            border: InputBorder.none,
                          ),
                          onTap: () {},
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Stack(
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.white,
                            size: 26,
                          ),
                          onPressed: () {},
                        ),
                        Positioned(
                          right: -2,
                          top: -2,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Color(0xFFEE4D2D),
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 14,
                                minHeight: 14,
                              ),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Stack(
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.chat_bubble_outline_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                          onPressed: () {},
                        ),
                        Positioned(
                          right: -2,
                          top: -2,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Color(0xFFEE4D2D),
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 14,
                                minHeight: 14,
                              ),
                              child: const Text(
                                '9+',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 7,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  SizedBox(
                    height: 150,
                    child: PageView.builder(
                      controller: _bannerController,
                      itemCount: _banners.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentBannerIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        final banner = _banners[index];
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [banner['color1'], banner['color2']],
                            ),
                          ),
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  banner['tag'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                banner['title'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                banner['subtitle'],
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 12,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 16,
                    child: Row(
                      children: List.generate(
                        _banners.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: _currentBannerIndex == index ? 16 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: _currentBannerIndex == index
                                ? Colors.white
                                : Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(12.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final cat = _categories[index];
                    return InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: cat['color'].withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              cat['icon'],
                              color: cat['color'],
                              size: 26,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            cat['name'],
                            style: TextStyle(
                              color: Colors.grey[800],
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: _categories.length,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 8,
                color: Colors.grey[200],
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Text(
                      'FLASH SALE',
                      style: TextStyle(
                        color: Color(0xFFEE4D2D),
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildCountdownBox('01'),
                    const Text(' : ', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFEE4D2D))),
                    _buildCountdownBox('45'),
                    const Text(' : ', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFEE4D2D))),
                    _buildCountdownBox('12'),
                    const Spacer(),
                    Text(
                      'Lihat Semua >',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    final product = _products[index];
                    return Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: product['imageBg'],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                product['imageIcon'],
                                color: product['imageColor'],
                                size: 40,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Rp${product['price']}',
                            style: const TextStyle(
                              color: Color(0xFFEE4D2D),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                LinearProgressIndicator(
                                  value: 0.65 - (index * 0.15),
                                  minHeight: 12,
                                  backgroundColor: Colors.orange[100],
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    Color(0xFFEE4D2D),
                                  ),
                                ),
                                const Positioned(
                                  child: Text(
                                    'TERJUAL',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 12),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 8,
                color: Colors.grey[200],
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Color(0xFFECECEC),
                      width: 1.5,
                    ),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.stars, color: Color(0xFFEE4D2D), size: 20),
                    SizedBox(width: 8),
                    Text(
                      'REKOMENDASI SERU',
                      style: TextStyle(
                        color: Color(0xFFEE4D2D),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(8.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.68,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = _products[index];
                    return Card(
                      color: Colors.white,
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () {},
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Stack(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    color: product['imageBg'],
                                    child: Icon(
                                      product['imageIcon'],
                                      color: product['imageColor'],
                                      size: 55,
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 4,
                                      ),
                                      color: const Color(0xFFFDE047),
                                      child: Column(
                                        children: [
                                          Text(
                                            '${product['discount']}%',
                                            style: const TextStyle(
                                              color: Color(0xFFEE4D2D),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 10,
                                            ),
                                          ),
                                          const Text(
                                            'OFF',
                                            style: TextStyle(
                                              color: Color(0xFFEE4D2D),
                                              fontSize: 7,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (product['freeShipping'])
                                    Positioned(
                                      bottom: 6,
                                      left: 6,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF10B981),
                                          borderRadius: BorderRadius.circular(2),
                                        ),
                                        child: const Row(
                                          children: [
                                            Icon(
                                              Icons.local_shipping,
                                              color: Colors.white,
                                              size: 10,
                                            ),
                                            SizedBox(width: 2),
                                            Text(
                                              'Free',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 8,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 5,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      product['name'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[800],
                                        height: 1.3,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: const Color(0xFFEE4D2D)),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                      child: const Text(
                                        'Pilihan Murah',
                                        style: TextStyle(
                                          color: Color(0xFFEE4D2D),
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Rp${product['price']}',
                                          style: const TextStyle(
                                            color: Color(0xFFEE4D2D),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                        Text(
                                          '${product['sold']} Terjual',
                                          style: TextStyle(
                                            color: Colors.grey[500],
                                            fontSize: 9,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      product['location'],
                                      style: TextStyle(
                                        color: Colors.grey[500],
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: _products.length,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFEE4D2D),
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home, color: Color(0xFFEE4D2D)),
            label: 'Rekomendasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.feed_outlined),
            activeIcon: Icon(Icons.feed, color: Color(0xFFEE4D2D)),
            label: 'Feed',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.live_tv_outlined),
            activeIcon: Icon(Icons.live_tv, color: Color(0xFFEE4D2D)),
            label: 'Shopee Live',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none_rounded),
            activeIcon: Icon(Icons.notifications, color: Color(0xFFEE4D2D)),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person, color: Color(0xFFEE4D2D)),
            label: 'Saya',
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownBox(String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        val,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
