import 'package:flutter/material.dart';
import '../widget/MenuCard.dart';
import 'posts_screen.dart';
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05A090),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 20, color: Color(0xFF05A090)),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Hello", style: TextStyle(fontSize: 18, color: Colors.white70)),
                    Text("Sravan",
                      style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Dashboard",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),


            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  MenuCard(
                    title: 'Posts',
                    icon: Icons.article,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PostsScreen()),
                    ),
                  ),
                  MenuCard(title: 'Profile', icon: Icons.person, onTap: () {}),
                  MenuCard(title: 'Settings', icon: Icons.settings, onTap: () {}),
                  MenuCard(title: 'Help', icon: Icons.help, onTap: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
