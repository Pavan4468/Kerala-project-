import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FamousFoodsTab extends StatelessWidget {
  const FamousFoodsTab({super.key});

  // Famous Kerala foods data
  static final List<Map<String, String>> famousFoods = [
    {
      'name': 'Appam with Stew',
      'description':
          'Soft, lacy pancakes made from fermented rice batter served with rich coconut milk vegetable or chicken stew. A classic Kerala breakfast.',
      'image':
          'https://images.unsplash.com/photo-1627308595200-6d8d2c5f8d6b?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Kerala Sadhya',
      'description':
          'Traditional vegetarian feast served on a banana leaf with 20–30 dishes including sambar, avial, thoran, rasam, payasam and more.',
      'image':
          'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Fish Curry (Meen Curry)',
      'description':
          'Tangy and spicy red fish curry made with kudampuli (Malabar tamarind), coconut milk and fragrant spices. Best with rice or kappa.',
      'image':
          'https://images.unsplash.com/photo-1627308594171-5a6a5e6a5e6b?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Puttu with Kadala Curry',
      'description':
          'Steamed cylindrical rice cake layered with coconut, served with black chickpea curry. A very popular breakfast combination.',
      'image':
          'https://images.unsplash.com/photo-1613769049987-b31b641f25b1?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Malabar Parotta & Beef Fry',
      'description':
          'Layered, flaky flatbread paired with spicy, slow-cooked beef fry. A favorite combo in North Kerala (Malabar region).',
      'image':
          'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Chemmeen (Prawn) Roast',
      'description':
          'Prawns cooked in thick masala of shallots, coconut, curry leaves and spices until dry and intensely flavorful.',
      'image':
          'https://images.unsplash.com/photo-1627308595200-6d8d2c5f8d6b?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Idiyappam with Egg Curry',
      'description':
          'String hoppers (steamed rice noodles) served with spicy egg curry or vegetable stew. Light and delicious.',
      'image':
          'https://images.unsplash.com/photo-1613769049987-b31b641f25b1?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Banana Chips',
      'description':
          'Thinly sliced raw banana deep-fried in coconut oil and seasoned with salt. Kerala’s most famous snack.',
      'image':
          'https://images.unsplash.com/photo-1627308594171-5a6a5e6a5e6b?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Payasam (Kheer)',
      'description':
          'Sweet dessert made with milk, jaggery/caramelized sugar, rice/vermicelli, ghee, nuts and cardamom. Served at every festival.',
      'image':
          'https://images.unsplash.com/photo-1606491956689-2ea866880c84?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Kappa Biriyani / Kappa Masala',
      'description':
          'Tapioca (cassava) cooked with spices, coconut and sometimes meat. A rustic, flavorful dish from central Kerala.',
      'image':
          'https://images.unsplash.com/photo-1613769049987-b31b641f25b1?auto=format&fit=crop&w=800&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey.shade50,
            Colors.grey.shade100,
          ],
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: famousFoods.length,
        itemBuilder: (context, index) {
          final food = famousFoods[index];
          return FoodCard(food: food);
        },
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final Map<String, String> food;

  const FoodCard({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Food Image
          Image.network(
            food['image']!,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 180,
              color: Colors.grey[300],
              child: const Icon(Icons.restaurant, size: 60, color: Colors.grey),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food['name']!,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  food['description']!,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    height: 1.45,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 12),

                // Small tag-style indicators
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildTag('Authentic Kerala', Colors.teal),
                    _buildTag('Must Try', Colors.orange),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}