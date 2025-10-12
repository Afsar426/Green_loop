import 'package:flutter/material.dart';
import '../community/community_screen.dart';
import '../ai/ai_agent_help_screen.dart';
import '../waste/waste_log_screen.dart';
import '../compost/compost_guide_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  static const routeName = '/dashboard';
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreenLoop Dashboard'),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          // Animated eco background (Lottie or gradient)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFB2FF59), Color(0xFF388E3C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.green.shade200,
                      child: Icon(Icons.person, size: 36, color: Colors.green.shade700),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text('Hello, [UserName] 🌿',
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.group),
                      color: Colors.green,
                      tooltip: 'Community',
                      onPressed: () {
                        Navigator.pushNamed(context, CommunityScreen.routeName);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.support_agent),
                      color: Colors.green,
                      tooltip: 'AI Help',
                      onPressed: () {
                        Navigator.pushNamed(context, AIAgentHelpScreen.routeName);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.eco),
                      color: Colors.green,
                      tooltip: 'Compost Guide',
                      onPressed: () {
                        Navigator.pushNamed(context, CompostGuideScreen.routeName);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _DashboardCard(title: 'Waste Tracked', value: '12 kg', icon: Icons.delete, color: Colors.orange),
                    _DashboardCard(title: 'Compost Generated', value: '5 kg', icon: Icons.eco, color: Colors.green),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _DashboardCard(title: 'Plants Growing', value: '8', icon: Icons.local_florist, color: Colors.teal),
                    _DashboardCard(title: 'Community Points', value: '1200', icon: Icons.star, color: Colors.amber),
                  ],
                ),
                const SizedBox(height: 32),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Icon(Icons.forum, color: Colors.green.shade700, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Connect with your eco-community! Share compost, tips, and veggies. 🌱',
                          style: TextStyle(fontSize: 18, color: Colors.green.shade900),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, CommunityScreen.routeName);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: const Text('Join', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 32,
            right: 32,
            child: FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, WasteLogScreen.routeName);
              },
              backgroundColor: Colors.green,
              child: const Icon(Icons.add),
              tooltip: 'Log Waste',
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const _DashboardCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Container(
        width: 140,
        height: 120,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
