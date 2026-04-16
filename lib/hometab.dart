import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kerala/FamousFoodsTab.dart';
import 'package:kerala/KeralaCultureTab.dart';
import 'package:kerala/KeralaHotelsTab.dart';
import 'package:kerala/KeralaPlacesTab.dart';
import 'package:kerala/MalayalamWordsTab.dart';


class KeralaHomeTab extends StatefulWidget {
  const KeralaHomeTab({super.key, required bool isTeacher});

  @override
  _KeralaHomeTabState createState() => _KeralaHomeTabState();
}

class _KeralaHomeTabState extends State<KeralaHomeTab> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<Widget> _pages = [
    const KeralaPlacesTab(),
    const SouthIndianWordsTab(),
    const KeralaHotelsTab(),
    const FamousFoodsTab(),
    const KeralaCultureTab(),
  ];

  final List<Color> _iconColors = [
    const Color(0xFFF97316), // Orange for Places
    const Color(0xFF3B82F6), // Blue for Malayalam Words
    const Color(0xFFEAB308), // Yellow for Hotels
    const Color(0xFF10B981), // Green for Famous Foods
    const Color(0xFF8B5CF6), // Purple for Culture
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _animationController.forward().then((_) => _animationController.reverse());
  }

  void _onDrawerItemSelected(String value) {
    Navigator.pop(context); // Close the drawer
    if (value == 'Kerala Guide') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const KeralaGuidePage()),
      );
    } else if (value == 'Resources') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ResourcesPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFFF5F5F5)),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text(
          'Explorer',
          style: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFF5F5F5),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFF1F1F1F),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0D0D0D),
                Color(0xFF1F1F1F),
              ],
            ),
          ),
          child: Column(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF8B5CF6),
                      Color(0xFF6D28D9),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Kerala Menu',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFF5F5F5),
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.book, color: Color(0xFFF5F5F5)),
                title: Text(
                  'Kerala Guide',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFF5F5F5),
                  ),
                ),
                onTap: () => _onDrawerItemSelected('Kerala Guide'),
              ),
              ListTile(
                leading: const Icon(Icons.lightbulb, color: Color(0xFFF5F5F5)),
                title: Text(
                  'Resources',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFF5F5F5),
                  ),
                ),
                onTap: () => _onDrawerItemSelected('Resources'),
              ),
            ],
          ),
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0D0D0D),
                Color(0xFF1F1F1F),
              ],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return BottomNavigationBar(
                currentIndex: _currentIndex,
                type: BottomNavigationBarType.fixed,
                selectedItemColor: const Color(0xFFF97316),
                unselectedItemColor: Colors.white70,
                backgroundColor: Colors.transparent,
                elevation: 0,
                selectedLabelStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                items: [
                  BottomNavigationBarItem(
                    icon: Transform.scale(
                      scale: _currentIndex == 0 ? _scaleAnimation.value : 1.0,
                      child: Icon(
                        Icons.location_on,
                        size: 32,
                        color: _currentIndex == 0 ? _iconColors[0] : Colors.white70,
                      ),
                    ),
                    label: 'Places',
                  ),
                  BottomNavigationBarItem(
                    icon: Transform.scale(
                      scale: _currentIndex == 1 ? _scaleAnimation.value : 1.0,
                      child: Icon(
                        Icons.language,
                        size: 32,
                        color: _currentIndex == 1 ? _iconColors[1] : Colors.white70,
                      ),
                    ),
                    label: 'Malayalam',
                  ),
                  BottomNavigationBarItem(
                    icon: Transform.scale(
                      scale: _currentIndex == 2 ? _scaleAnimation.value : 1.0,
                      child: Icon(
                        Icons.hotel,
                        size: 32,
                        color: _currentIndex == 2 ? _iconColors[2] : Colors.white70,
                      ),
                    ),
                    label: 'Hotels',
                  ),
                  BottomNavigationBarItem(
                    icon: Transform.scale(
                      scale: _currentIndex == 3 ? _scaleAnimation.value : 1.0,
                      child: Icon(
                        Icons.restaurant,
                        size: 32,
                        color: _currentIndex == 3 ? _iconColors[3] : Colors.white70,
                      ),
                    ),
                    label: 'Foods',
                  ),
                  BottomNavigationBarItem(
                    icon: Transform.scale(
                      scale: _currentIndex == 4 ? _scaleAnimation.value : 1.0,
                      child: Icon(
                        Icons.people,
                        size: 32,
                        color: _currentIndex == 4 ? _iconColors[4] : Colors.white70,
                      ),
                    ),
                    label: 'Culture',
                  ),
                ],
                onTap: _onTabTapped,
              );
            },
          ),
        ),
      ),
    );
  }
}

// Placeholder widgets for the new tabs (create separate files for full implementation)









class KeralaGuidePage extends StatelessWidget {
  const KeralaGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Implement overall Kerala guide
    return const Scaffold(body: Center(child: Text('Kerala Guide')));
  }
}

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Implement resources
    return const Scaffold(body: Center(child: Text('Resources')));
  }
}