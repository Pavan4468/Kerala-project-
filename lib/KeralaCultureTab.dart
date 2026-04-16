import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KeralaCultureTab extends StatefulWidget {
  const KeralaCultureTab({super.key});

  @override
  State<KeralaCultureTab> createState() => _KeralaCultureTabState();
}

class _KeralaCultureTabState extends State<KeralaCultureTab> {
  String _selectedState = 'Kerala';

  final List<String> states = ['Kerala', 'Andhra Pradesh', 'Tamil Nadu'];

  // ==================== KERALA ====================
  static final List<Map<String, String>> keralaCulture = [
    {
      'title': 'Theyyam',
      'description': 'A ritual art form where performers become divine beings. Stunning costumes and fire performances.',
      'image': 'https://images.unsplash.com/photo-1546778316-dfda79f1c84e?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Kathakali',
      'description': 'Classical dance-drama famous for elaborate makeup and powerful expressions.',
      'image': 'https://images.unsplash.com/photo-1691075209051-00bf980a8a05?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Mohiniyattam',
      'description': 'Graceful classical dance performed by women – the dance of the enchantress.',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTevii_Owpr02J6p1zzjPLV0ulMZAE7zDn8w&s',
    },
    {
      'title': 'Onam Festival',
      'description': 'Kerala’s grand harvest festival with Pookalam, boat races, and Sadhya feast.',
      'image': 'https://plus.unsplash.com/premium_photo-1695908426418-d352a624f017?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Kalaripayattu',
      'description': 'Ancient martial art of Kerala, considered the mother of all martial arts.',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR86zNbkQyRiFn-Czz2g8LqO0nYPUhK9ckoGQ&s',
    },
    {
      'title': 'Houseboats',
      'description': 'Luxurious floating cottages on the scenic backwaters.',
      'image': 'https://plus.unsplash.com/premium_photo-1697729600773-5b039ef17f3b?w=600&auto=format&fit=crop&q=60',
    },
  ];

  // ==================== ANDHRA PRADESH ====================
  static final List<Map<String, String>> andhraCulture = [
    {
      'title': 'Kuchipudi',
      'description': 'Classical dance form known for its fast rhythms and expressive storytelling.',
      'image': 'https://images.unsplash.com/photo-1609766360180-1f9c5c4f5c5e?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Sankranti',
      'description': 'Famous harvest festival with kite flying and traditional celebrations.',
      'image': 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Tirupati Balaji',
      'description': 'One of the world’s most visited pilgrimage sites.',
      'image': 'https://images.unsplash.com/photo-1583258292688-d0213dc5a3a8?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Carnatic Music',
      'description': 'Rich tradition of classical music and instruments like Veena.',
      'image': 'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=600&auto=format&fit=crop&q=60',
    },
  ];

  // ==================== TAMIL NADU ====================
  static final List<Map<String, String>> tamilCulture = [
    {
      'title': 'Bharatanatyam',
      'description': 'One of the oldest classical dances of India with precise footwork and expressions.',
      'image': 'https://images.unsplash.com/photo-1609766360180-1f9c5c4f5c5e?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Pongal Festival',
      'description': 'Harvest festival celebrated with Kolam and traditional Pongal dish.',
      'image': 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Dravidian Temples',
      'description': 'Magnificent temples with towering gopurams like Madurai Meenakshi.',
      'image': 'https://images.unsplash.com/photo-1583417319070-4a13d4a5e8c5?w=600&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Carnatic Music',
      'description': 'Ancient classical music tradition with legendary composers.',
      'image': 'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=600&auto=format&fit=crop&q=60',
    },
  ];

  List<Map<String, String>> get currentList {
    if (_selectedState == 'Andhra Pradesh') return andhraCulture;
    if (_selectedState == 'Tamil Nadu') return tamilCulture;
    return keralaCulture;
  }

  MaterialColor get primarySwatch {
    if (_selectedState == 'Andhra Pradesh') return Colors.orange;
    if (_selectedState == 'Tamil Nadu') return Colors.deepOrange;
    return Colors.brown;
  }

  @override
  Widget build(BuildContext context) {
    final swatch = primarySwatch;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [swatch.shade50, swatch.shade100],
        ),
      ),
      child: Column(
        children: [
          // State Selector
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
              ),
              child: Row(
                children: states.map((state) {
                  final isSelected = _selectedState == state;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedState = state),
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: isSelected ? swatch : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          state,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : Colors.grey[700],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Culture List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: currentList.length,
              itemBuilder: (context, index) {
                final item = currentList[index];
                return CultureCard(item: item, primarySwatch: swatch);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CultureCard extends StatelessWidget {
  final Map<String, String> item;
  final MaterialColor primarySwatch;

  const CultureCard({super.key, required this.item, required this.primarySwatch});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            item['image']!,
            height: 190,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 190,
              color: primarySwatch.shade200,
              child: Icon(Icons.auto_awesome, size: 60, color: primarySwatch),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title']!,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: primarySwatch.shade800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item['description']!,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: primarySwatch.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _KeralaCultureTabState()._selectedState, // Shows current state
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: primarySwatch.shade700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}