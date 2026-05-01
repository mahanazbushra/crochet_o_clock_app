import 'package:supabase_flutter/supabase_flutter.dart';

class Product {
  final int id;
  final String name;
  final String category;
  final String emoji; // Keeping emoji as a fallback
  final String? imagePath; // Path in Supabase storage bucket
  final double price;
  final String description;
  final String bgColor;
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.emoji,
    this.imagePath,
    required this.price,
    required this.description,
    required this.bgColor,
    this.isNew = false,
  });

  String get imageUrl {
    if (imagePath == null) return '';
    // This assumes your bucket is named 'product-images' and is public
    return Supabase.instance.client.storage
        .from('product-images')
        .getPublicUrl(imagePath!);
  }
}

final List<Product> allProducts = [
  Product(
    id: 1,
    name: 'Sunflower Tote Bag',
    category: 'Bags',
    emoji: '👜',
    imagePath: 'sunflower_tote.jpg', // Example path
    price: 850,
    description: 'Cheerful & spacious handwoven bag perfect for daily use.',
    bgColor: 'FDF0D5',
    isNew: true,
  ),
  Product(
    id: 2,
    name: 'Boho Market Bag',
    category: 'Bags',
    emoji: '🛍️',
    imagePath: 'boho_market.jpg',
    price: 720,
    description: 'Open-weave design with sturdy handles. Eco-friendly!',
    bgColor: 'F0EDD5',
  ),
  Product(
    id: 3,
    name: 'Chunky Throw Blanket',
    category: 'Home',
    emoji: '🛋️',
    imagePath: 'chunky_blanket.jpg',
    price: 1800,
    description: 'Super soft, oversized blanket. Your sofa\'s best friend.',
    bgColor: 'F5E8E0',
    isNew: true,
  ),
  Product(
    id: 4,
    name: 'Flower Coasters (Set of 4)',
    category: 'Home',
    emoji: '🌸',
    imagePath: 'flower_coasters.jpg',
    price: 480,
    description: 'Adorable daisy coasters that protect & decorate.',
    bgColor: 'F0E8F0',
  ),
  Product(
    id: 5,
    name: 'Puff Stitch Beanie',
    category: 'Wearables',
    emoji: '🎩',
    imagePath: 'beanie.jpg',
    price: 650,
    description: 'Warm & stylish winter beanie with a textured puff design.',
    bgColor: 'E8F0F5',
  ),
  Product(
    id: 6,
    name: 'Summer Crop Cardigan',
    category: 'Wearables',
    emoji: '👚',
    imagePath: 'cardigan.jpg',
    price: 1400,
    description: 'Breezy open-front cardigan, perfect for layering.',
    bgColor: 'F5F0E8',
    isNew: true,
  ),
  Product(
    id: 7,
    name: 'Baby Gift Set',
    category: 'Gifts',
    emoji: '🎁',
    imagePath: 'baby_set.jpg',
    price: 950,
    description: 'Includes booties, a mini hat & a lovey — so precious!',
    bgColor: 'F5E8ED',
  ),
  Product(
    id: 8,
    name: 'Amigurumi Bunny',
    category: 'Gifts',
    emoji: '🐰',
    imagePath: 'bunny.jpg',
    price: 580,
    description: 'Handmade plush bunny, a perfect gift for any age.',
    bgColor: 'EEF5E8',
    isNew: true,
  ),
];
