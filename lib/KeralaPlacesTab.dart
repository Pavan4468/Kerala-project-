import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KeralaPlacesTab extends StatefulWidget {
  const KeralaPlacesTab({super.key});

  @override
  State<KeralaPlacesTab> createState() => _KeralaPlacesTabState();
}

class _KeralaPlacesTabState extends State<KeralaPlacesTab> {
  String _selectedState = 'Kerala';

  final List<String> states = ['Kerala', 'Andhra Pradesh', 'Tamil Nadu'];

  // ==================== KERALA PLACES ====================
  final List<Map<String, dynamic>> keralaPlaces = [
    {
      'name': 'Munnar',
      'image': 'https://images.unsplash.com/photo-1580818135730-ebd11086660b?w=600&auto=format&fit=crop&q=60',
      'description': 'Known as the "Kashmir of South India", famous for tea plantations and misty hills.',
      'location': 'Idukki District',
      'entryFee': 'Most areas free • Tea Museum: ₹100-150',
      'bestTime': 'September to May',
      'highlights': 'Tea gardens, Eravikulam National Park, Mattupetty Dam, Echo Point',
    },
    {
      'name': 'Alleppey (Alappuzha)',
      'image': 'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=600&auto=format&fit=crop&q=60',
      'description': 'Backwater capital of Kerala with houseboat cruises and beaches.',
      'location': 'Alappuzha District',
      'entryFee': 'Houseboat: ₹4,000–₹12,000 per night',
      'bestTime': 'November to February',
      'highlights': 'Backwater cruises, Alleppey Beach, Marari Beach',
    },
    {
      'name': 'Kochi (Cochin)',
      'image': 'https://plus.unsplash.com/premium_photo-1697729442042-c071ef0415b0?w=600&auto=format&fit=crop&q=60',
      'description': 'Historic port city blending culture, history and modernity.',
      'location': 'Ernakulam District',
      'entryFee': 'Fort Kochi: Free',
      'bestTime': 'October to March',
      'highlights': 'Chinese Fishing Nets, Mattancherry Palace, Marine Drive',
    },
    {
      'name': 'Kovalam Beach',
      'image': 'https://images.unsplash.com/photo-1581440085947-d56dd0ef209a?w=600&auto=format&fit=crop&q=60',
      'description': 'World-famous beach resort with golden sands and Ayurvedic spas.',
      'location': 'Thiruvananthapuram District',
      'entryFee': 'Free (beach)',
      'bestTime': 'November to February',
      'highlights': 'Lighthouse Beach, Hawa Beach, Vizhinjam',
    },
    {
      'name': 'Wayanad',
      'image': 'https://plus.unsplash.com/premium_photo-1697730310113-e44fced8e86c?w=600&auto=format&fit=crop&q=60',
      'description': 'Wildlife sanctuaries, waterfalls and lush forests.',
      'location': 'Wayanad District',
      'entryFee': 'Sanctuary: ₹50-300',
      'bestTime': 'October to May',
      'highlights': 'Edakkal Caves, Chembra Peak, Banasura Dam',
    },
  ];

  // ==================== ANDHRA PRADESH PLACES ====================
  final List<Map<String, dynamic>> andhraPlaces = [
    {
      'name': 'Visakhapatnam (Vizag)',
      'image': 'https://plus.unsplash.com/premium_photo-1669750817438-3f7f3112de8d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8QkVBQ0h8ZW58MHx8MHx8fDA%3D',
      'description': 'Beautiful coastal city with pristine beaches and submarine museum.',
      'location': 'Visakhapatnam District',
      'entryFee': 'Beaches: Free • Submarine: ₹50',
      'bestTime': 'October to March',
      'highlights': 'RK Beach, Kailasagiri, Araku Valley, Submarine Museum',
    },
    {
      'name': 'Tirupati',
      'image': 'https://images.unsplash.com/photo-1583258292688-d0213dc5a3a8?w=600&auto=format&fit=crop&q=60',
      'description': 'One of the most visited pilgrimage sites in the world.',
      'location': 'Chittoor District',
      'entryFee': 'Temple: Free (Darshan may have charges)',
      'bestTime': 'September to February',
      'highlights': 'Tirumala Temple, Venkateswara Swamy, Sri Padmavathi Temple',
    },
    {
      'name': 'Araku Valley',
      'image': 'https://images.unsplash.com/photo-1609766360180-1f9c5c4f5c5e?w=600&auto=format&fit=crop&q=60',
      'description': 'Hill station with coffee plantations, waterfalls and tribal culture.',
      'location': 'Alluri Sitharama Raju District',
      'entryFee': 'Entry: ₹20-50',
      'bestTime': 'October to March',
      'highlights': 'Borra Caves, Katiki Waterfalls, Coffee Plantations',
    },
    {
      'name': 'Srisailam',
      'image': 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=600&auto=format&fit=crop&q=60',
      'description': 'Famous Jyotirlinga temple on the banks of Krishna River.',
      'location': 'Nandyal District',
      'entryFee': 'Free',
      'bestTime': 'October to February',
      'highlights': 'Mallikarjuna Swamy Temple, Bhramaramba Temple',
    },
  ];

  // ==================== TAMIL NADU PLACES ====================
  final List<Map<String, dynamic>> tamilPlaces = [
    {
      'name': 'Ooty',
      'image': 'https://images.unsplash.com/photo-1723709431768-d749b0d814b9?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8d2F5YW5hZHxlbnwwfHwwfHx8MA%3D%3D',
      'description': 'Queen of Hill Stations with beautiful botanical gardens and tea estates.',
      'location': 'Nilgiris District',
      'entryFee': 'Garden: ₹50',
      'bestTime': 'April to June',
      'highlights': 'Botanical Garden, Nilgiri Mountain Railway, Doddabetta Peak',
    },
    {
      'name': 'Madurai',
      'image': 'https://images.unsplash.com/photo-1583417319070-4a13d4a5e8c5?w=600&auto=format&fit=crop&q=60',
      'description': 'Temple city famous for the magnificent Meenakshi Temple.',
      'location': 'Madurai District',
      'entryFee': 'Meenakshi Temple: Free',
      'bestTime': 'October to March',
      'highlights': 'Meenakshi Temple, Thirumalai Nayakkar Palace',
    },
    {
      'name': 'Kanyakumari',
      'image': 'https://images.unsplash.com/photo-1607054931379-95e37fc6684b?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'description': 'Southernmost tip of India where three seas meet.',
      'location': 'Kanyakumari District',
      'entryFee': 'Vivekananda Rock: ₹50',
      'bestTime': 'October to March',
      'highlights': 'Vivekananda Memorial, Thiruvalluvar Statue, Sunset Point',
    },
    {
      'name': 'Hampi',
      'image': 'https://images.unsplash.com/photo-1609766360180-1f9c5c4f5c5e?w=600&auto=format&fit=crop&q=60',
      'description': 'UNESCO World Heritage site with ancient Vijayanagara ruins.',
      'location': 'Vijayanagara District',
      'entryFee': '₹40 (Indian) • ₹600 (Foreign)',
      'bestTime': 'October to February',
      'highlights': 'Virupaksha Temple, Vittala Temple, Lotus Mahal',
    },
  ];

  List<Map<String, dynamic>> get currentPlaces {
    if (_selectedState == 'Andhra Pradesh') return andhraPlaces;
    if (_selectedState == 'Tamil Nadu') return tamilPlaces;
    return keralaPlaces;
  }

  MaterialColor get primarySwatch {
    if (_selectedState == 'Andhra Pradesh') return Colors.orange;
    if (_selectedState == 'Tamil Nadu') return Colors.deepOrange;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final swatch = primarySwatch;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Discover ${_selectedState}',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  shadows: const [Shadow(color: Colors.black45, blurRadius: 6)],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [swatch.shade700, swatch.shade900],
                  ),
                ),
                child: const Opacity(
                  opacity: 0.25,
                  child: Icon(Icons.landscape, size: 140, color: Colors.white),
                ),
              ),
            ),
            backgroundColor: swatch.shade700,
          ),

          // State Selector
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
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
          ),

          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final place = currentPlaces[index];
                  return PlaceCard(
                    place: place,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlaceDetailScreen(place: place),
                        ),
                      );
                    },
                  );
                },
                childCount: currentPlaces.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== PlaceCard & PlaceDetailScreen (Unchanged) ====================
class PlaceCard extends StatelessWidget {
  final Map<String, dynamic> place;
  final VoidCallback onTap;

  const PlaceCard({super.key, required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12, offset: const Offset(0, 6)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                place['image'],
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(color: Colors.grey.shade200, child: const Center(child: CircularProgressIndicator()));
                },
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.broken_image, size: 60, color: Colors.grey),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.75)],
                      stops: const [0.5, 1.0],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(place['name'], style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                      Text(place['location'], style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70)),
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

class PlaceDetailScreen extends StatelessWidget {
  final Map<String, dynamic> place;

  const PlaceDetailScreen({super.key, required this.place});

  static const Color darkGreen = Color(0xFF1AA34A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(place['name'], style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.w700, color: Colors.white)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(place['image'], fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withOpacity(0.15), Colors.black.withOpacity(0.75)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 16)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('About ${place['name']}', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: darkGreen)),
                        const SizedBox(height: 16),
                        Text(place['description'], style: GoogleFonts.poppins(fontSize: 15.5, height: 1.6)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Chips and Highlights remain same as your original code
                  // (I kept your _buildChip and highlights logic unchanged)
                  Wrap(
                    spacing: 12,
                    runSpacing: 16,
                    children: [
                      _buildChip(icon: Icons.location_on_rounded, label: place['location'], color: darkGreen),
                      _buildChip(icon: Icons.currency_rupee_rounded, label: place['entryFee'], color: darkGreen, allowMultiLine: true),
                      _buildChip(icon: Icons.calendar_today_rounded, label: place['bestTime'], color: darkGreen),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Text('Highlights', style: GoogleFonts.poppins(fontSize: 21, fontWeight: FontWeight.w700, color: darkGreen)),
                  const SizedBox(height: 16),
                  ...?place['highlights']?.toString().split(', ').map<Widget>((h) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle_rounded, color: darkGreen, size: 22),
                            const SizedBox(width: 12),
                            Expanded(child: Text(h.trim(), style: GoogleFonts.poppins(fontSize: 15.5, height: 1.5))),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip({required IconData icon, required String label, required Color color, bool allowMultiLine = false}) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 200),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.w600, color: color),
                maxLines: allowMultiLine ? 2 : 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}