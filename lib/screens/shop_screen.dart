import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme.dart';
import '../models/product.dart';
import '../models/cart_provider.dart';
import 'cart_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String _selectedCategory = 'All';
  final categories = ['All', 'Bags', 'Home', 'Wearables', 'Gifts'];

  List<Product> get filteredProducts => _selectedCategory == 'All'
      ? allProducts
      : allProducts.where((p) => p.category == _selectedCategory).toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('✦  Handmade Collection', style: GoogleFonts.lato(
                fontSize: 11, fontWeight: FontWeight.w700,
                color: AppColors.mauve, letterSpacing: 1.5,
              )),
              const SizedBox(height: 6),
              Text('Our Shop', style: GoogleFonts.playfairDisplay(
                fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.cocoa,
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Filter tabs
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (ctx, i) {
              final cat = categories[i];
              final active = cat == _selectedCategory;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: active ? AppColors.mauve : Colors.transparent,
                    border: Border.all(
                      color: active ? AppColors.mauve : AppColors.blush,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    cat,
                    style: GoogleFonts.lato(
                      fontSize: 13, fontWeight: FontWeight.w700,
                      color: active ? AppColors.white : AppColors.cocoa,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        // Products grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.52,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemCount: filteredProducts.length,
            itemBuilder: (ctx, i) => _ProductCard(product: filteredProducts[i]),
          ),
        ),
      ],
    );
  }
}

class _ProductCard extends StatefulWidget {
  final Product product;
  const _ProductCard({required this.product});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 150),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _parseColor(String hex) {
    return Color(int.parse('FF$hex', radix: 16));
  }

  void _addToCart(BuildContext context) {
    context.read<CartProvider>().addToCart(widget.product);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Text(widget.product.emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 10),
            Expanded(child: Text(
              '${widget.product.name} added to cart!',
              style: GoogleFonts.lato(fontWeight: FontWeight.w700),
            )),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
              },
              child: Text('View Cart', style: GoogleFonts.lato(
                color: AppColors.yarnYellow, fontWeight: FontWeight.w700,
              )),
            ),
          ],
        ),
        backgroundColor: AppColors.cocoa,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.cocoa.withOpacity(0.06),
                blurRadius: 15, offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image area
              Stack(
                children: [
                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: _parseColor(p.bgColor),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: p.imageUrl.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: p.imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(
                                child: Opacity(
                                  opacity: 0.3,
                                  child: Text(p.emoji, style: const TextStyle(fontSize: 40)),
                                ),
                              ),
                              errorWidget: (context, url, error) => Center(
                                child: Text(p.emoji, style: const TextStyle(fontSize: 52)),
                              ),
                            )
                          : Center(
                              child: Text(p.emoji, style: const TextStyle(fontSize: 52)),
                            ),
                    ),
                  ),
                  if (p.isNew)
                    Positioned(
                      top: 10, left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.rose,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('NEW', style: GoogleFonts.lato(
                          fontSize: 10, fontWeight: FontWeight.w700,
                          color: Colors.white, letterSpacing: 0.8,
                        )),
                      ),
                    ),
                ],
              ),
              // Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.category.toUpperCase(), style: GoogleFonts.lato(
                        fontSize: 10, fontWeight: FontWeight.w700,
                        color: AppColors.mauve, letterSpacing: 1,
                      )),
                      const SizedBox(height: 4),
                      Text(p.name, style: GoogleFonts.playfairDisplay(
                        fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                      ), maxLines: 2, overflow: TextOverflow.ellipsis),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('৳${p.price.toStringAsFixed(0)}', style: GoogleFonts.playfairDisplay(
                            fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                          )),
                          GestureDetector(
                            onTap: () => _addToCart(context),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.lightPink,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(Icons.add, color: AppColors.mauve, size: 18),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
