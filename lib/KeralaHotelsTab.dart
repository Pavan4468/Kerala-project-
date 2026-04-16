import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class KeralaHotelsTab extends StatefulWidget {
  const KeralaHotelsTab({super.key});

  @override
  State<KeralaHotelsTab> createState() => _KeralaHotelsTabState();
}

class _KeralaHotelsTabState extends State<KeralaHotelsTab> {
  // Sample hotel data
  final List<Map<String, dynamic>> hotels = [
    {
      'name': 'The Leela Kovalam',
      'location': 'Kovalam Beach, Thiruvananthapuram',
      'price': '₹18,000 – ₹32,000',
      'rating': 4.7,
      'reviews': 1248,
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'description':
          'Luxury beachfront resort with private beach, infinity pool & award-winning spa.',
    },
    {
      'name': 'Marari Beach Resort',
      'location': 'Marari Beach, Alleppey',
      'price': '₹14,500 – ₹25,000',
      'rating': 4.6,
      'reviews': 987,
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'description':
          'Eco-friendly Ayurvedic resort right on the beach with traditional Kerala architecture.',
    },
    {
      'name': 'Brunton Boatyard',
      'location': 'Fort Kochi, Kochi',
      'price': '₹16,000 – ₹28,000',
      'rating': 4.8,
      'reviews': 1123,
      'image':
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'description':
          'Heritage hotel with colonial charm, excellent seafood restaurant & Kochi backwater views.',
    },
    {
      'name': 'Kumarakom Lake Resort',
      'location': 'Kumarakom, Kottayam',
      'price': '₹12,000 – ₹22,000',
      'rating': 4.5,
      'reviews': 1456,
      'image':
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'description':
          'Traditional Kerala-style villas with private plunge pools overlooking Vembanad Lake.',
    },
    {
      'name': 'Niraamaya Surya Samudra',
      'location': 'Kovalam, Thiruvananthapuram',
      'price': '₹15,000 – ₹29,000',
      'rating': 4.7,
      'reviews': 876,
      'image':
          'https://images.unsplash.com/photo-1561501878-aabd62634533?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'description':
          'Clifftop luxury resort with stunning sea views, infinity pool & excellent Ayurveda center.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade100,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: hotels.length,
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return HotelCard(
            hotel: hotel,
            onBook: () => _showBookingBottomSheet(context, hotel),
          );
        },
      ),
    );
  }

  void _showBookingBottomSheet(BuildContext context, Map<String, dynamic> hotel) {
    DateTime? checkIn;
    DateTime? checkOut;
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: DraggableScrollableSheet(
                initialChildSize: 0.9,
                minChildSize: 0.5,
                maxChildSize: 0.95,
                expand: false,
                builder: (context, scrollController) {
                  return SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Book ${hotel['name']}',
                              style: GoogleFonts.poppins(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          hotel['location'],
                          style: GoogleFonts.poppins(
                            color: Colors.grey[700],
                            fontSize: 15,
                          ),
                        ),
                        const Divider(height: 32),

                        // Dates
                        Text(
                          'Select Dates',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _DateSelector(
                                label: 'Check-in',
                                date: checkIn,
                                onTap: () async {
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime.now().add(const Duration(days: 365)),
                                  );
                                  if (picked != null) {
                                    setModalState(() => checkIn = picked);
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _DateSelector(
                                label: 'Check-out',
                                date: checkOut,
                                onTap: () async {
                                  if (checkIn == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Please select check-in first')),
                                    );
                                    return;
                                  }
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: checkIn!.add(const Duration(days: 1)),
                                    firstDate: checkIn!.add(const Duration(days: 1)),
                                    lastDate: DateTime.now().add(const Duration(days: 365)),
                                  );
                                  if (picked != null) {
                                    setModalState(() => checkOut = picked);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Guest Details
                        Text(
                          'Guest Details',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),

                        TextField(
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: 'Full Name',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            prefixIcon: const Icon(Icons.person),
                          ),
                        ),
                        const SizedBox(height: 16),

                        TextField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: 'Phone Number',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            prefixIcon: const Icon(Icons.phone),
                          ),
                        ),
                        const SizedBox(height: 16),

                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            prefixIcon: const Icon(Icons.email),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Book Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              if (checkIn == null || checkOut == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please select check-in and check-out dates')),
                                );
                                return;
                              }
                              if (nameController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please enter your name')),
                                );
                                return;
                              }

                              // Here you would normally call your booking API
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Booking request sent for ${hotel['name']}'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text(
                              'Confirm Booking',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class HotelCard extends StatelessWidget {
  final Map<String, dynamic> hotel;
  final VoidCallback onBook;

  const HotelCard({
    super.key,
    required this.hotel,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hotel Image
          Stack(
            children: [
              Image.network(
                hotel['image'],
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: const Icon(Icons.hotel, size: 80, color: Colors.grey),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    hotel['price'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hotel['name'],
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[700]),
                    const SizedBox(width: 4),
                    Text(
                      hotel['location'],
                      style: GoogleFonts.poppins(
                        color: Colors.grey[700],
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Row(
                  children: [
                    ...List.generate(5, (index) {
                      return Icon(
                        index < hotel['rating'].floor()
                            ? Icons.star
                            : index < hotel['rating']
                                ? Icons.star_half
                                : Icons.star_border,
                        size: 18,
                        color: Colors.amber,
                      );
                    }),
                    const SizedBox(width: 8),
                    Text(
                      '${hotel['rating']} • ${hotel['reviews']} reviews',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                Text(
                  hotel['description'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[800],
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        // You can show reviews dialog or navigate to reviews page
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Reviews section coming soon')),
                        );
                      },
                      icon: const Icon(Icons.rate_review, size: 18),
                      label: const Text('Reviews'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.teal,
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: onBook,
                      icon: const Icon(Icons.calendar_today, size: 8),
                      label: const Text('Book Now'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateSelector extends StatelessWidget {
  final String label;
  final DateTime? date;
  final VoidCallback onTap;

  const _DateSelector({
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
           
          ],
        ),
      ),
    );
  }
}

class DateFormat {
}