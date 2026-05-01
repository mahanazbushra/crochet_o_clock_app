import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero blob
          Container(
            width: double.infinity,
            height: 240,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.lightPink, AppColors.blush],
              ),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Stack(
              children: [
                Center(child: Text('🧶', style: const TextStyle(fontSize: 80))),
                Positioned(
                  bottom: 20, right: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.yarnYellow,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(
                        color: AppColors.cocoa.withOpacity(0.12),
                        blurRadius: 20, offset: const Offset(0, 6),
                      )],
                    ),
                    child: Column(
                      children: [
                        Text('5+', style: GoogleFonts.playfairDisplay(
                          fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                        )),
                        Text('YEARS', style: GoogleFonts.lato(
                          fontSize: 10, fontWeight: FontWeight.w700,
                          color: AppColors.cocoa, letterSpacing: 1,
                        )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Text('✦  Our Story', style: GoogleFonts.lato(
            fontSize: 11, fontWeight: FontWeight.w700,
            color: AppColors.mauve, letterSpacing: 1.5,
          )),
          const SizedBox(height: 8),
          Text('Where Every Stitch is a Labour of Love', style: GoogleFonts.playfairDisplay(
            fontSize: 26, fontWeight: FontWeight.w600, color: AppColors.cocoa, height: 1.3,
          )),
          const SizedBox(height: 16),
          Text(
            'Crochet O\'Clock was born from a simple passion — turning yarn into something magical. We believe handmade is always more special, and every piece we create carries warmth, intention, and a personal touch you simply can\'t find in a store.',
            style: GoogleFonts.lato(fontSize: 15, color: AppColors.warmTan, height: 1.8),
          ),
          const SizedBox(height: 12),
          Text(
            'Each creation is made to order, meaning every item is unique and made just for you. We take pride in the quality of our materials and the love we pour into every stitch.',
            style: GoogleFonts.lato(fontSize: 15, color: AppColors.warmTan, height: 1.8),
          ),
          const SizedBox(height: 32),
          _buildFeatures(),
          const SizedBox(height: 32),
          _buildValuesSection(),
        ],
      ),
    );
  }

  Widget _buildFeatures() {
    final features = [
      ('🌿', 'Natural Materials', 'We source only the softest, most sustainable yarns for every creation.'),
      ('🎨', 'Custom Orders Welcome', 'Want a specific colour or design? We love bringing your vision to life.'),
      ('📦', 'Lovingly Packaged', 'Each item is wrapped beautifully — perfect as a gift or a treat for yourself.'),
      ('⏱️', 'Made to Order', 'Every item is made fresh for you, ensuring the highest quality.'),
    ];
    return Column(
      children: features.map((f) => Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(
            color: AppColors.cocoa.withOpacity(0.04),
            blurRadius: 12, offset: const Offset(0, 4),
          )],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: AppColors.lightPink,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: Text(f.$1, style: const TextStyle(fontSize: 22))),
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
      )).toList(),
    );
  }

  Widget _buildValuesSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cocoa,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Our Promise', style: GoogleFonts.playfairDisplay(
            fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.cream,
          )),
          const SizedBox(height: 12),
          Text(
            'Every piece leaving our hands is inspected for quality, crafted with care, and packed with love. If you\'re ever not satisfied, we\'ll make it right.',
            style: GoogleFonts.lato(fontSize: 14, color: AppColors.blush, height: 1.7),
          ),
          const SizedBox(height: 20),
          Row(
            children: ['🌸', '🧶', '💕', '✨'].map((e) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(e, style: const TextStyle(fontSize: 28)),
            )).toList(),
          ),
        ],
      ),
    );
  }
}
