import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  void _sendMessage() {
    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty || _msgCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please fill all fields', style: GoogleFonts.lato(fontWeight: FontWeight.w700)),
        backgroundColor: AppColors.rose,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ));
      return;
    }
    _nameCtrl.clear(); _emailCtrl.clear(); _msgCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('✉️  Message sent! We\'ll reply soon.', style: GoogleFonts.lato(fontWeight: FontWeight.w700)),
      backgroundColor: AppColors.cocoa,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('✦  Get in Touch', style: GoogleFonts.lato(
            fontSize: 11, fontWeight: FontWeight.w700,
            color: AppColors.mauve, letterSpacing: 1.5,
          )),
          const SizedBox(height: 6),
          Text("We'd Love to\nHear From You", style: GoogleFonts.playfairDisplay(
            fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.cocoa, height: 1.3,
          )),
          const SizedBox(height: 10),
          Text(
            'Have a custom order in mind? Questions about our pieces? We\'re always happy to chat!',
            style: GoogleFonts.lato(fontSize: 14, color: AppColors.warmTan, height: 1.6),
          ),
          const SizedBox(height: 28),
          // Contact info cards
          ..._contactItems().map((item) => Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                color: AppColors.cocoa.withOpacity(0.04),
                blurRadius: 10, offset: const Offset(0, 3),
              )],
            ),
            child: Row(
              children: [
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Center(child: Text(item.$1, style: const TextStyle(fontSize: 20))),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.$2, style: GoogleFonts.lato(
                      fontSize: 11, fontWeight: FontWeight.w700,
                      color: AppColors.mauve, letterSpacing: 1,
                    )),
                    const SizedBox(height: 2),
                    Text(item.$3, style: GoogleFonts.lato(
                      fontSize: 14, color: AppColors.cocoa,
                    )),
                  ],
                ),
              ],
            ),
          )),
          const SizedBox(height: 28),
          // Contact form
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.cocoa,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Send a Message', style: GoogleFonts.playfairDisplay(
                  fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.cream,
                )),
                const SizedBox(height: 20),
                _darkField('Your Name', _nameCtrl, hint: 'Enter your name'),
                _darkField('Email', _emailCtrl, hint: 'your@email.com', keyboardType: TextInputType.emailAddress),
                _darkField('Message', _msgCtrl, hint: 'Tell us about your order or inquiry...', maxLines: 4),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _sendMessage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blush,
                      foregroundColor: AppColors.cocoa,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Send Message ✦', style: GoogleFonts.lato(
                      fontSize: 15, fontWeight: FontWeight.w700,
                    )),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  List<(String, String, String)> _contactItems() => [
    ('📍', 'LOCATION', 'Dhaka, Bangladesh'),
    ('📧', 'EMAIL', 'hello@crochetoclock.com'),
    ('📱', 'WHATSAPP / PHONE', '+880 1700-000000'),
    ('🕐', 'WORKING HOURS', 'Sun – Thu: 10am – 8pm'),
  ];

  Widget _darkField(String label, TextEditingController controller, {
    String? hint, TextInputType? keyboardType, int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.lato(
            fontSize: 11, fontWeight: FontWeight.w700,
            color: AppColors.blush, letterSpacing: 1,
          )),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: GoogleFonts.lato(color: AppColors.cream, fontSize: 14),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.lato(color: AppColors.blush.withOpacity(0.5), fontSize: 14),
              filled: true,
              fillColor: Colors.white.withOpacity(0.08),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.blush.withOpacity(0.3), width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.blush.withOpacity(0.3), width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.blush, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
