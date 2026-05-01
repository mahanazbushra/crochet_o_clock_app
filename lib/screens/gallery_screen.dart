import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  static const _items = [
    ('🧶', 'FDF0D5', true),
    ('🌸', 'F0E8F0', false),
    ('☀️', 'F5F0E8', false),
    ('🌷', 'FAE8E0', false),
    ('🌿', 'EEF5E8', false),
    ('🦋', 'E8F0F5', false),
    ('🌼', 'FDF0D5', false),
    ('🎀', 'F5E8ED', false),
    ('🍀', 'EEF5E8', false),
  ];

  Color _parseColor(String hex) {
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('✦  Our Work', style: GoogleFonts.lato(
                  fontSize: 11, fontWeight: FontWeight.w700,
                  color: AppColors.mauve, letterSpacing: 1.5,
                )),
                const SizedBox(height: 6),
                Text('Gallery', style: GoogleFonts.playfairDisplay(
                  fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                )),
                const SizedBox(height: 8),
                Text(
                  'A peek into the cozy world of Crochet O\'Clock — each piece made with patience, colour, and craft.',
                  style: GoogleFonts.lato(fontSize: 14, color: AppColors.warmTan, height: 1.6),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
                  (ctx, i) {
                final item = _items[i];
                return GestureDetector(
                  onTap: () => _showDetail(ctx, item),
                  child: Hero(
                    tag: 'gallery_$i',
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: _parseColor(item.$2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text(item.$1, style: TextStyle(
                          fontSize: item.$3 ? 52 : 38,
                        )),
                      ),
                    ),
                  ),
                );
              },
              childCount: _items.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.lightPink,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Want to see more?', style: GoogleFonts.playfairDisplay(
                        fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                      )),
                      const SizedBox(height: 6),
                      Text('Follow us on Instagram\n@crochetoclock.bd', style: GoogleFonts.lato(
                        fontSize: 13, color: AppColors.warmTan, height: 1.5,
                      )),
                    ],
                  )),
                  Text('📸', style: const TextStyle(fontSize: 40)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showDetail(BuildContext context, (String, String, bool) item) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Color(int.parse('FF${item.$2}', radix: 16)),
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(item.$1, style: const TextStyle(fontSize: 80)),
              const SizedBox(height: 16),
              Text('Handmade with love 🧶', style: GoogleFonts.playfairDisplay(
                fontSize: 18, color: AppColors.cocoa, fontStyle: FontStyle.italic,
              )),
            ],
          ),
        ),
      ),
    );
  }
}
