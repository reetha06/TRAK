import 'package:flutter/material.dart';

// --- Shared Color Definitions (Copied from lib/compensation_claims_page.dart) ---
final Color primaryColor = const Color(0xFF1E88E5); // Blue (used for active nav item)
final Color accentColor = const Color(0xFFD84315); // Orange/Red
final Color greenAppBar = const Color(0xFF4CAF50); // Green color from the profile image

// --- Profile Page Widget ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Mock data for the user profile
  final String userName = 'Niya Biju';
  final String village = 'Kaliyar';
  final String phone = '9123456789';
  final String gramSabha = 'Kaliyar';
  final String language = 'Malayalam';

  // Mock data for activity stats
  final List<Map<String, dynamic>> activityStats = const [
    {'title': 'Reports Filed', 'count': 12, 'icon': Icons.description, 'color': Color(0xFF3F51B5)}, // Indigo
    {'title': 'Wildlife Alerts', 'count': 8, 'icon': Icons.pets_rounded, 'color': Color(0xFFFF9800)}, // Orange
    {'title': 'Youth Points', 'count': 3, 'icon': Icons.monetization_on, 'color': Color(0xFF4CAF50)}, // Green
    {'title': 'Recognitions', 'count': 245, 'icon': Icons.star, 'color': Color(0xFF9C27B0)}, // Purple
  ];

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- App Bar (Using the green color from the image) ---
      appBar: AppBar(
        backgroundColor: greenAppBar,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () => _showSnackBar(context, 'Editing Profile...'),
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
            // 1. User Information Card
            _buildUserInfoCard(context),
            const SizedBox(height: 25),

            // 2. Activity Section Title
            Text(
              'Your Activity',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // 3. Activity Grid
            _buildActivityGrid(context),
          ],
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBar: CustomBottomNavBar(
        // 'Profile' is the active index (4)
        initialIndex: 4, 
        onTapped: (index) {
          // This would typically handle navigation to other pages
          _showSnackBar(context, 'Navigating to Index $index');
        },
      ),
    );
  }

  // Helper function to build the User Info Card
  Widget _buildUserInfoCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Profile Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: greenAppBar,
              ),
              child: const Icon(Icons.person_outline, color: Colors.white, size: 50),
            ),
            const SizedBox(height: 12),
            // Name and Location
            Text(
              userName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              village,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),
            
            // Detailed Information List (2 columns)
            _buildDetailRow('Phone:', phone),
            _buildDetailRow('Gram Sabha:', gramSabha),
            _buildDetailRow('Language:', language),
          ],
        ),
      ),
    );
  }

  // Helper widget for profile detail rows
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
          ),
        ],
      ),
    );
  }

  // Helper function to build the Activity Grid
  Widget _buildActivityGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activityStats.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.2, // Adjust aspect ratio for a taller look
      ),
      itemBuilder: (context, index) {
        final stat = activityStats[index];
        return _ActivityTile(
          title: stat['title'],
          count: stat['count'],
          icon: stat['icon'],
          color: stat['color'],
          onTap: () => _showSnackBar(context, 'Tapped ${stat['title']}'),
        );
      },
    );
  }
}

// Helper Widget for Activity Grid Tile
class _ActivityTile extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActivityTile({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Icon(icon, color: color, size: 30),
              const Spacer(),
              // Count (Large, bold number)
              Text(
                '$count',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900, fontSize: 36, color: color),
              ),
              const SizedBox(height: 4),
              // Title (Small description)
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Component 4: Custom Bottom Navigation Bar (Copied from the Canvas for standalone runnability) ---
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
          activeIcon: Icon(Icons.article),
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
