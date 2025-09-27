// lib/home_page.dart

import 'package:flutter/material.dart';
import 'package:trak/grievancereport_page.dart';
import 'package:trak/signin_page.dart';
import 'package:trak/wildlifealert_page.dart';
import 'package:trak/compensationclaims_page.dart';
import 'package:trak/profile_page.dart';
// Note: You would typically pass user data here, but we'll use mock data.

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Mock data for the user (in a real app, this comes from authentication)
  final String userName = 'Tracker'; 
  final Color primaryColor = Colors.blueAccent;
  final Color secondaryColor = const Color(0xFF1E4620); // Using a placeholder for a dark text color

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'TRAK Dashboard',
          style: TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder:  (context)=>const SignInPage()));
          },
        ),
        backgroundColor: primaryColor, // Consistent primary color
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              // TODO: Navigate to Notifications
            },
            tooltip: 'Notifications',
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              // TODO: Implement actual logout logic here
              // Example: Navigate back to the InitialPage
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Welcome Message ---
            Text(
              'Hello, $userName! 👋',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your tracking summary at a glance.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            
            const SizedBox(height: 40),
            
            // --- Key Metrics ---
            _buildMetricCard(
              title: 'Total Assets Tracked',
              value: '4,500',
              icon: Icons.inventory_2_outlined,
              color: primaryColor,
            ),

            const SizedBox(height: 20),
            
            _buildMetricCard(
              title: 'Open Issues',
              value: '5',
              icon: Icons.error_outline,
              color: Colors.orange, // Use a contrasting alert color
            ),
            
            const SizedBox(height: 40),

            // --- Quick Actions Grid ---
            Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 15),
            _buildQuickActionsGrid(context),
            
            const SizedBox(height: 40),
            
            // --- Recent Activity List ---
            Text(
              'Timeline',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 15),
            _buildRecentActivityList(),
          ],
        ),
      ),
    );
  }

  // --- Widget Builders ---

  Widget _buildMetricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          Icon(icon, size: 50, color: color.withOpacity(0.7)),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid(BuildContext context) {
    // Mock actions
    final List<Map<String, dynamic>> actions = [
      {'title': 'wildlife Alert', 'icon': Icons.add_circle, 'color': primaryColor},
      {'title': 'compensation Claims', 'icon': Icons.analytics, 'color': primaryColor},
      {'title': 'Grievance Reports', 'icon': Icons.search, 'color': primaryColor},
      {'title': 'profile', 'icon': Icons.settings, 'color': primaryColor},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15.0,
        mainAxisSpacing: 15.0,
        childAspectRatio: 1.8, 
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return InkWell(
          onTap: ()  {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const WildlifeAlertPage(),
                    ),
                  );
                },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: primaryColor.withOpacity(0.1), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(action['icon'], size: 35, color: action['color']),
                const SizedBox(height: 8),
                Text(
                  action['title'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRecentActivityList() {
    // Mock Activity Data
    final List<String> activity = [
      'Item #T1001 added successfully.',
      'Report R-2024-Q3 generated and saved.',
      'Alert: Item #T005 battery low.',
      'User Profile updated.',
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activity.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          elevation: 0, // Keep the design clean and flat
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: primaryColor.withOpacity(0.1)),
          ),
          child: ListTile(
            leading: Icon(Icons.check_circle_outline, color: index == 2 ? Colors.redAccent : primaryColor),
            title: Text(
              activity[index],
              style: TextStyle(
                fontWeight: index == 2 ? FontWeight.bold : FontWeight.normal,
                color: index == 2 ? Colors.redAccent : Colors.black87,
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () {
              // TODO: Navigate to activity details
            },
          ),
        );
      },
    );
  }
}