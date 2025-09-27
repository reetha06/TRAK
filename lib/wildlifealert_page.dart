import 'package:flutter/material.dart';
// Note: Assuming NavItem enum and primaryColor logic from home_page.dart's context
// For a standalone page, we define the necessary items here or assume they are imported.
// For this example, I'll define the color and NavItem enum again for self-containment.

enum NavItem { home, report, wildlife, claims, profile }

// Define the primary colors used across the app
const Color primaryColor = Color(0xFF1B5E20); // Dark Green
const Color accentColor = Color(0xFF388E3C); // Medium Green

// --- Custom Widget for Animal Selection Grid Item ---

class AnimalSelectionCard extends StatelessWidget {
  final String title;
  final String riskLevel;
  final Color riskColor;
  final Widget animalIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const AnimalSelectionCard({
    super.key,
    required this.title,
    required this.riskLevel,
    required this.riskColor,
    required this.animalIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isSelected ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSelected
            ? BorderSide(color: accentColor, width: 2.5)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Animal Icon (Using custom Emojis/Icons for visual differentiation)
              animalIcon,
              const SizedBox(height: 8),

              // 2. Animal Title
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),

              // 3. Risk Level Tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: riskColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: riskColor.withOpacity(0.5)),
                ),
                child: Text(
                  riskLevel,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: riskColor,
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

// --- Main Wildlife Alert Page Widget ---

class WildlifeAlertPage extends StatefulWidget {
  const WildlifeAlertPage({super.key});

  @override
  State<WildlifeAlertPage> createState() => _WildlifeAlertPageState();
}

class _WildlifeAlertPageState extends State<WildlifeAlertPage> {
  String? _selectedAnimal;
  String _selectedUrgency = 'Medium'; // Default selection from the image
  NavItem _selectedNavItem = NavItem.wildlife; // Highlight 'Wildlife' in the nav bar

  final List<Map<String, dynamic>> animals = [
    {
      'title': 'Elephant',
      'risk': 'high risk',
      'color': Colors.red.shade700,
      'icon': const Text('🐘', style: TextStyle(fontSize: 32)),
    },
    {
      'title': 'Leopard',
      'risk': 'high risk',
      'color': Colors.red.shade700,
      'icon': const Text('🐆', style: TextStyle(fontSize: 32)),
    },
    {
      'title': 'Bear',
      'risk': 'high risk',
      'color': Colors.red.shade700,
      'icon': const Text('🐻', style: TextStyle(fontSize: 32)),
    },
    {
      'title': 'Wild Boar',
      'risk': 'medium risk',
      'color': Colors.amber.shade700,
      'icon': const Text('🐗', style: TextStyle(fontSize: 32)),
    },
    {
      'title': 'Deer',
      'risk': 'low risk',
      'color': Colors.green.shade700,
      'icon': const Text('🦌', style: TextStyle(fontSize: 32)),
    },
    {
      'title': 'Other',
      'risk': 'medium risk',
      'color': Colors.amber.shade700,
      'icon': const Icon(Icons.psychology, size: 32, color: Colors.deepPurple), // Using a generic icon
    },
  ];
  
  void _onItemTapped(int index) {
    setState(() {
      _selectedNavItem = NavItem.values[index];
      // Implement navigation logic here (e.g., Navigator.push for the Report page)
      print("Navigating to: ${_selectedNavItem.toString()}");
      // Note: You would typically use Navigator to change pages, but for this self-contained file, we only change the state.
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Placeholder for back navigation
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Wildlife Alert',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            
            // --- 1. Emergency Banner ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning, color: Colors.red.shade700, size: 30),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Emergency Wildlife Alert',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Report dangerous wildlife immediately',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.red.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // --- 2. Select Animal Type Title ---
            const Text(
              'Select Animal Type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            
            // --- 3. Animal Selection Grid ---
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 3 columns as per the image
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemCount: animals.length,
              itemBuilder: (context, index) {
                final animal = animals[index];
                return AnimalSelectionCard(
                  title: animal['title'],
                  riskLevel: animal['risk'],
                  riskColor: animal['color'],
                  animalIcon: animal['icon'],
                  isSelected: _selectedAnimal == animal['title'],
                  onTap: () {
                    setState(() {
                      _selectedAnimal = animal['title'];
                    });
                  },
                );
              },
            ),
            
            const SizedBox(height: 32),
            
            // --- 4. Urgency Level Title ---
            const Text(
              'Urgency Level',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),

            // --- 5. Urgency Level Radio Buttons ---
            _buildUrgencyRadio('High', 'High - Immediate danger', Colors.red.shade700),
            _buildUrgencyRadio('Medium', 'Medium - Potential threat', Colors.orange.shade700),
            _buildUrgencyRadio('Low', 'Low - Just spotted', Colors.green.shade700),
            
            const SizedBox(height: 32),

            // --- 6. Submit Button (Action to file the alert) ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedAnimal == null
                    ? null // Disable button if no animal is selected
                    : () {
                        print('Submitting Alert: Animal: $_selectedAnimal, Urgency: $_selectedUrgency');
                        // TODO: Implement submission logic (voice/text input, image capture, API call)
                      },
                child: const Text('Submit Wildlife Alert'),
              ),
            ),
          ],
        ),
      ),
      
      // --- 7. Bottom Navigation Bar (Copied from HomePage for consistency) ---
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey.shade600,
        currentIndex: _selectedNavItem.index,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mic_outlined),
            activeIcon: Icon(Icons.mic),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets_outlined),
            activeIcon: Icon(Icons.pets),
            label: 'Wildlife',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: 'Claims',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Helper method to build the radio list tile for urgency selection
  Widget _buildUrgencyRadio(String value, String title, Color color) {
    return RadioListTile<String>(
      title: Text(
        title,
        style: TextStyle(
          color: _selectedUrgency == value ? color : Colors.black87,
          fontWeight: _selectedUrgency == value ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      value: value,
      groupValue: _selectedUrgency,
      onChanged: (String? newValue) {
        setState(() {
          _selectedUrgency = newValue!;
        });
      },
      activeColor: color,
      contentPadding: EdgeInsets.zero,
    );
  }
}
