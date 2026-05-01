import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../models/cart_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  String _paymentMethod = 'card';
  bool _isProcessing = false;

  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  final _cardNameCtrl = TextEditingController();
  final _cardNumCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();

  @override
  void dispose() {
    for (final c in [
      _firstNameCtrl, _lastNameCtrl, _emailCtrl, _phoneCtrl,
      _addressCtrl, _cityCtrl, _postalCtrl,
      _cardNameCtrl, _cardNumCtrl, _expiryCtrl, _cvvCtrl,
    ]) { c.dispose(); }
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isProcessing = false);
    context.read<CartProvider>().clearCart();
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        backgroundColor: AppColors.white,
        child: Padding(
          padding: const EdgeInsets.all(36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🎉', style: const TextStyle(fontSize: 60)),
              const SizedBox(height: 16),
              Text('Order Placed!', style: GoogleFonts.playfairDisplay(
                fontSize: 26, fontWeight: FontWeight.w600, color: AppColors.cocoa,
              )),
              const SizedBox(height: 12),
              Text(
                'Thank you so much! Your cozy crochet pieces are on their way. We\'ll send you a confirmation shortly. 🧶💕',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(fontSize: 14, color: AppColors.warmTan, height: 1.7),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Continue Shopping'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout', style: GoogleFonts.playfairDisplay(
          fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.cocoa,
        )),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          color: AppColors.cocoa,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildOrderSummary(cart),
            const SizedBox(height: 24),
            _sectionTitle('Delivery Information'),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: _buildField('First Name', _firstNameCtrl, hint: 'Tanha')),
              const SizedBox(width: 12),
              Expanded(child: _buildField('Last Name', _lastNameCtrl, hint: 'Rahman')),
            ]),
            _buildField('Email', _emailCtrl, hint: 'hello@example.com', keyboardType: TextInputType.emailAddress),
            _buildField('Phone', _phoneCtrl, hint: '+880 1700-000000', keyboardType: TextInputType.phone),
            _buildField('Street Address', _addressCtrl, hint: 'House 12, Road 5, Block B'),
            Row(children: [
              Expanded(child: _buildField('City', _cityCtrl, hint: 'Dhaka')),
              const SizedBox(width: 12),
              Expanded(child: _buildField('Postal Code', _postalCtrl, hint: '1212')),
            ]),
            const SizedBox(height: 24),
            _sectionTitle('Payment Method'),
            const SizedBox(height: 16),
            _buildPaymentMethodSelector(),
            const SizedBox(height: 20),
            if (_paymentMethod == 'card') ...[
              _buildField('Cardholder Name', _cardNameCtrl, hint: 'Name on card'),
              _buildField('Card Number', _cardNumCtrl, hint: '•••• •••• •••• ••••',
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(16)],
              ),
              Row(children: [
                Expanded(child: _buildField('Expiry', _expiryCtrl, hint: 'MM / YY')),
                const SizedBox(width: 12),
                Expanded(child: _buildField('CVV', _cvvCtrl, hint: '•••',
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
                  obscure: true,
                )),
              ]),
            ] else if (_paymentMethod == 'bkash') ...[
              _buildField('bKash Number', _phoneCtrl, hint: '01XXXXXXXXX', keyboardType: TextInputType.phone),
            ] else ...[
              _buildField('Nagad Number', _phoneCtrl, hint: '01XXXXXXXXX', keyboardType: TextInputType.phone),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [BoxShadow(
            color: AppColors.cocoa.withOpacity(0.06),
            blurRadius: 16, offset: const Offset(0, -4),
          )],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _placeOrder,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  disabledBackgroundColor: AppColors.mauve.withOpacity(0.5),
                ),
                child: _isProcessing
                    ? const SizedBox(
                  height: 20, width: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : Text(
                  '🔒  Place Order — ৳${cart.total.toStringAsFixed(0)}',
                  style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_outline, size: 14, color: AppColors.warmTan),
                const SizedBox(width: 6),
                Text('Your payment is safe & encrypted', style: GoogleFonts.lato(
                  fontSize: 12, color: AppColors.warmTan,
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary(CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.lightPink.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.blush.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: GoogleFonts.playfairDisplay(
            fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.cocoa,
          )),
          const SizedBox(height: 14),
          ...cart.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Text(item.product.emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(child: Text(
                  '${item.product.name} × ${item.quantity}',
                  style: GoogleFonts.lato(fontSize: 13, color: AppColors.cocoa),
                )),
                Text('৳${item.total.toStringAsFixed(0)}', style: GoogleFonts.lato(
                  fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.cocoa,
                )),
              ],
            ),
          )),
          const Divider(color: Color(0xFFF2C4B2)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total', style: GoogleFonts.lato(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.cocoa)),
              Text('৳${cart.total.toStringAsFixed(0)}', style: GoogleFonts.playfairDisplay(
                fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.cocoa,
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title, style: GoogleFonts.lato(
      fontSize: 11, fontWeight: FontWeight.w700,
      color: AppColors.mauve, letterSpacing: 1.5,
    ));
  }

  Widget _buildPaymentMethodSelector() {
    final methods = [
      ('card', '💳', 'Credit/Debit Card'),
      ('bkash', '📱', 'bKash'),
      ('nagad', '📲', 'Nagad'),
    ];
    return Row(
      children: methods.map((m) {
        final selected = _paymentMethod == m.$1;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _paymentMethod = m.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: selected ? AppColors.lightPink : AppColors.white,
                border: Border.all(
                  color: selected ? AppColors.mauve : AppColors.blush,
                  width: selected ? 2 : 1.5,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Text(m.$2, style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 4),
                  Text(m.$3, style: GoogleFonts.lato(
                    fontSize: 10, fontWeight: FontWeight.w700,
                    color: selected ? AppColors.mauve : AppColors.warmTan,
                  ), textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildField(
      String label,
      TextEditingController controller, {
        String? hint,
        TextInputType? keyboardType,
        List<TextInputFormatter>? inputFormatters,
        bool obscure = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.lato(
            fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.cocoa,
          )),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            obscureText: obscure,
            validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
            style: GoogleFonts.lato(fontSize: 15, color: AppColors.dark),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.lato(color: const Color(0xFFC4A99A), fontSize: 14),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.blush, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.blush, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.mauve, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFD98B78), width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

