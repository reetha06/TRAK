import 'package:flutter/material.dart';

// --- Shared Color Definitions (Copied from main.dart for context) ---
// In a real app, these would typically come from a centralized theme file.
final Color primaryColor = const Color(0xFF1E88E5); // Blue
final Color accentColor = const Color(0xFFD84315); // Orange/Red
final Color cardColor = const Color(0xFFF0F4C3);   // Light background

// --- Compensation Claims Page Widget (Converted to StatefulWidget for better management) ---
class CompensationClaimsPage extends StatefulWidget {
  const CompensationClaimsPage({super.key});

  @override
  State<CompensationClaimsPage> createState() => _CompensationClaimsPageState();
}

class _CompensationClaimsPageState extends State<CompensationClaimsPage> {
  // Utility method now uses the State's context
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- App Bar ---
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Go back to previous screen
        ),
        title: const Text(
          'Compensation Claims',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded, color: Colors.white),
            onPressed: () {
              // Action for viewing past claims history
              _showSnackBar('Viewing Claims History...');
            },
          ),
        ],
        elevation: 0,
      ),

      // --- Body Content ---
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. Guidelines Card
            const CompensationGuidelinesCard(),
            const SizedBox(height: 25),

            // 2. Damage Type Selection Title
            Text(
              'Type of Damage',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),

            // 3. Damage Type Grid - Passing the callback function
            DamageTypeGrid(showSnackBar: _showSnackBar),
            const SizedBox(height: 25),

            // 4. Voice Description Title
            Text(
              'Describe the Damage',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),

            // 5. Voice Description Button - Passing the callback function
            Center(child: VoiceDescriptionButton(showSnackBar: _showSnackBar)),
          ],
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBar: CustomBottomNavBar(
        // 'Claims' is the active index (3)
        initialIndex: 3, 
        onTapped: (index) {
          // This would typically handle navigation to other pages
          _showSnackBar('Navigating to Index $index');
        },
      ),
    );
  }
}

// --- Component 1: Compensation Guidelines Card ---
class CompensationGuidelinesCard extends StatelessWidget {
  const CompensationGuidelinesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.blue.shade50, // Very light blue background
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Blue info icon
            Icon(Icons.info_outline, color: primaryColor, size: 28), 
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Compensation Guidelines',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: primaryColor),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'File claims within 48 hours of wildlife damage. Include photos and voice description for faster processing.',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Component 2: Damage Type Grid ---
class DamageTypeGrid extends StatelessWidget {
  // Pass the function down explicitly
  final void Function(String) showSnackBar;
  
  const DamageTypeGrid({super.key, required this.showSnackBar});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      childAspectRatio: 1.5, // Make tiles slightly wider than tall
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      physics: const NeverScrollableScrollPhysics(),
      children: <Widget>[
        _DamageTypeTile(
          title: 'Crop Damage',
          icon: Icons.grass_rounded,
          color: const Color(0xFF4CAF50), // Green
          onTap: showSnackBar,
        ),
        _DamageTypeTile(
          title: 'Property Damage',
          icon: Icons.home_rounded,
          color: const Color(0xFF2196F3), // Blue
          onTap: showSnackBar,
        ),
        _DamageTypeTile(
          title: 'Livestock Loss',
          icon: Icons.pets_rounded,
          color: const Color(0xFFFF9800), // Orange
          onTap: showSnackBar,
        ),
        _DamageTypeTile(
          title: 'Medical Expenses',
          icon: Icons.local_hospital_rounded,
          color: const Color(0xFFE91E63), // Red/Pink
          onTap: showSnackBar,
        ),
      ],
    );
  }
}

// Helper Widget for Grid Tile
class _DamageTypeTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final void Function(String) onTap; // New callback property

  const _DamageTypeTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap, // Initialize new property
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // Use the callback function
      onTap: () => onTap('Selected $title'),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Icon with colored background square
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Component 3: Voice Description Button ---
class VoiceDescriptionButton extends StatelessWidget {
  // Pass the function down explicitly
  final void Function(String) showSnackBar;

  const VoiceDescriptionButton({super.key, required this.showSnackBar});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // Use the callback function
      onTap: () => showSnackBar('Starting Voice Recording...'),
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50), // Green as seen in the image
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.green.shade200,
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Icon(Icons.mic, color: Colors.white, size: 50),
      ),
    );
  }
}


// --- Component 4: Custom Bottom Navigation Bar ---
class CustomBottomNavBar extends StatelessWidget {
  final int initialIndex;
  final Function(int) onTapped;

  const CustomBottomNavBar({
    super.key,
    required this.initialIndex,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: primaryColor, // Active color
      unselectedItemColor: Colors.grey.shade600,
      currentIndex: initialIndex,
      onTap: onTapped,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.mic_none),
          activeIcon: Icon(Icons.mic),
          label: 'Report',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.pets_outlined),
          activeIcon: Icon(Icons.pets),
          label: 'Wildlife',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.article_outlined),
          activeIcon: Icon(Icons.article), // Active icon for Claims
          label: 'Claims',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
