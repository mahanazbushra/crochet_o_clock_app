import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme.dart';
import '../models/cart_provider.dart';
import 'payment_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Cart", style: GoogleFonts.playfairDisplay(
          fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.cocoa,
        )),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          color: AppColors.cocoa,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (ctx, cart, _) {
          if (cart.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🛒', style: const TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  Text('Your cart is empty', style: GoogleFonts.playfairDisplay(
                    fontSize: 22, color: AppColors.cocoa,
                  )),
                  const SizedBox(height: 8),
                  Text('Add some cozy items!', style: GoogleFonts.lato(
                    fontSize: 15, color: AppColors.warmTan,
                  )),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Browse Shop'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: cart.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (ctx, i) {
                    final item = cart.items[i];
                    return _CartItemTile(item: item);
                  },
                ),
              ),
              _buildSummary(context, cart),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSummary(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [BoxShadow(
          color: AppColors.cocoa.withOpacity(0.08),
          blurRadius: 20, offset: const Offset(0, -5),
        )],
      ),
      child: Column(
        children: [
          _summaryRow('Subtotal', '৳${cart.subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 8),
          _summaryRow(
            'Shipping',
            cart.hasFreeShipping ? 'Free 🎉' : '৳${cart.shipping.toStringAsFixed(0)}',
          ),
          if (!cart.hasFreeShipping) ...[
            const SizedBox(height: 6),
            Text(
              'Add ৳${(1500 - cart.subtotal).toStringAsFixed(0)} more for free shipping!',
              style: GoogleFonts.lato(fontSize: 12, color: AppColors.dustySage),
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Color(0xFFF2C4B2)),
          ),
          _summaryRow('Total', '৳${cart.total.toStringAsFixed(0)}', isTotal: true),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaymentScreen()),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('Proceed to Checkout →', style: GoogleFonts.lato(
                fontSize: 16, fontWeight: FontWeight.w700,
              )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.lato(
          fontSize: isTotal ? 16 : 14,
          fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
          color: AppColors.cocoa,
        )),
        Text(value, style: GoogleFonts.playfairDisplay(
          fontSize: isTotal ? 18 : 14,
          fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
          color: AppColors.cocoa,
        )),
      ],
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final CartItem item;
  const _CartItemTile({required this.item});

  Color _parseColor(String hex) => Color(int.parse('FF$hex', radix: 16));

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    final p = item.product;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(
              color: _parseColor(p.bgColor),
              borderRadius: BorderRadius.circular(14),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: p.imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: p.imageUrl,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Center(
                        child: Text(p.emoji, style: const TextStyle(fontSize: 32)),
                      ),
                    )
                  : Center(child: Text(p.emoji, style: const TextStyle(fontSize: 32))),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.name, style: GoogleFonts.playfairDisplay(
                  fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.cocoa,
                )),
                const SizedBox(height: 4),
                Text('৳${p.price.toStringAsFixed(0)}', style: GoogleFonts.lato(
                  fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.mauve,
                )),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _qtyButton(
                      icon: Icons.remove,
                      onTap: () => cart.decrementQuantity(p.id),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('${item.quantity}', style: GoogleFonts.lato(
                        fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.cocoa,
                      )),
                    ),
                    _qtyButton(
                      icon: Icons.add,
                      onTap: () => cart.incrementQuantity(p.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => cart.removeFromCart(p.id),
                child: Icon(Icons.close, color: AppColors.blush, size: 20),
              ),
              const SizedBox(height: 24),
              Text('৳${item.total.toStringAsFixed(0)}', style: GoogleFonts.playfairDisplay(
                fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.cocoa,
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28, height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.blush, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 14, color: AppColors.cocoa),
      ),
    );
  }
}
