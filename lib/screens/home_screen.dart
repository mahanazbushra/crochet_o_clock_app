import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/cart_provider.dart';
import 'shop_screen.dart';
import 'about_screen.dart';
import 'gallery_screen.dart';
import 'cart_screen.dart';
import 'contact_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _heroAnimController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _heroAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _heroAnimController, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _heroAnimController, curve: Curves.easeOut),
    );
    _heroAnimController.forward();
  }

  @override
  void dispose() {
    _heroAnimController.dispose();
    super.dispose();
  }

  Widget _buildHomePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeroSection(),
          _buildStatsRow(),
          _buildFeaturedSection(),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.cream, AppColors.lightPink],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.lightPink,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '✦  Handmade with Love',
                  style: GoogleFonts.lato(
                    fontSize: 12, fontWeight: FontWeight.w700,
                    color: AppColors.mauve, letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 38, color: AppColors.cocoa, height: 1.2,
                  ),
                  children: [
                    const TextSpan(text: 'Cozy '),
                    TextSpan(
                      text: 'Crafts,\n',
                      style: TextStyle(color: AppColors.mauve, fontStyle: FontStyle.italic),
                    ),
                    const TextSpan(text: 'Timeless '),
                    TextSpan(
                      text: 'Warmth.',
                      style: TextStyle(color: AppColors.mauve, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Every stitch tells a story. Discover our handcrafted crochet pieces made with care, love, and the finest yarns — just for you.',
                style: GoogleFonts.lato(
                  fontSize: 15, color: AppColors.warmTan, height: 1.7,
                ),
              ),
              const SizedBox(height: 32),
              // Big emoji decoration
              Center(
                child: Text('🧶', style: TextStyle(fontSize: 80)),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => setState(() => _currentIndex = 1),
                      child: const Text('Shop Collection'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _currentIndex = 2),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.cocoa,
                        side: BorderSide(color: AppColors.blush, width: 1.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      ),
                      child: Text('Our Story', style: GoogleFonts.lato(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      ('500+', 'Customers'),
      ('120+', 'Designs'),
      ('100%', 'Handmade'),
    ];
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: stats.map((s) => Column(
          children: [
            Text(s.$1, style: GoogleFonts.playfairDisplay(
              fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.cocoa,
            )),
            const SizedBox(height: 4),
            Text(s.$2, style: GoogleFonts.lato(
              fontSize: 11, fontWeight: FontWeight.w700,
              color: AppColors.warmTan, letterSpacing: 1.1,
            )),
          ],
        )).toList(),
      ),
    );
  }

  Widget _buildFeaturedSection() {
    final features = [
      ('🌿', 'Natural Materials', 'We source the softest, most sustainable yarns.'),
      ('🎨', 'Custom Orders', 'Want a specific colour or design? We love it!'),
      ('📦', 'Lovingly Packaged', 'Each item wrapped beautifully — perfect as a gift.'),
    ];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('✦  Why Choose Us', style: GoogleFonts.lato(
            fontSize: 12, fontWeight: FontWeight.w700,
            color: AppColors.mauve, letterSpacing: 1.5,
          )),
          const SizedBox(height: 8),
          Text('Made With Heart', style: GoogleFonts.playfairDisplay(
            fontSize: 26, fontWeight: FontWeight.w600, color: AppColors.cocoa,
          )),
          const SizedBox(height: 24),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(child: Text(f.$1, style: const TextStyle(fontSize: 20))),
                ),
                const SizedBox(width: 16),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f.$2, style: GoogleFonts.playfairDisplay(
                      fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                    )),
                    const SizedBox(height: 4),
                    Text(f.$3, style: GoogleFonts.lato(
                      fontSize: 13, color: AppColors.warmTan, height: 1.5,
                    )),
                  ],
                )),
              ],
            ),
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomePage(),
      const ShopScreen(),
      const AboutScreen(),
      const GalleryScreen(),
      const ContactScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            style: GoogleFonts.playfairDisplay(fontSize: 22, color: AppColors.cocoa),
            children: [
              const TextSpan(text: 'Crochet '),
              TextSpan(
                text: "O'Clock",
                style: TextStyle(color: AppColors.mauve, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (ctx, cart, _) => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined),
                  color: AppColors.cocoa,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  ),
                ),
                if (cart.itemCount > 0)
                  Positioned(
                    right: 6, top: 6,
                    child: Container(
                      width: 18, height: 18,
                      decoration: BoxDecoration(
                        color: AppColors.mauve,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${cart.itemCount}',
                          style: GoogleFonts.lato(
                            fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.blush.withOpacity(0.5))),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.white,
          selectedItemColor: AppColors.mauve,
          unselectedItemColor: AppColors.warmTan,
          selectedLabelStyle: GoogleFonts.lato(fontSize: 11, fontWeight: FontWeight.w700),
          unselectedLabelStyle: GoogleFonts.lato(fontSize: 11),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.storefront_outlined), activeIcon: Icon(Icons.storefront), label: 'Shop'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), activeIcon: Icon(Icons.favorite), label: 'About'),
            BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), activeIcon: Icon(Icons.grid_view), label: 'Gallery'),
            BottomNavigationBarItem(icon: Icon(Icons.mail_outline), activeIcon: Icon(Icons.mail), label: 'Contact'),
          ],
        ),
      ),
    );
  }
}
