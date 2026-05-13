import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../themes/app_theme.dart';
import '../providers/user_provider.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.gear),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.primaryColor,
                      border: Border.all(color: Theme.of(context).cardColor, width: 4),
                    ),
                    child: const Icon(Icons.person, size: 50, color: Colors.black),
                  ),
                  const SizedBox(height: 16),
                  Text('Alex Johnson', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 24)),
                  const SizedBox(height: 4),
                  Text('Fitness Enthusiast', style: TextStyle(color: AppTheme.accentBlue)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatColumn(context, 'Weight', '70 kg'),
                Container(height: 40, width: 1, color: Theme.of(context).dividerColor),
                _buildStatColumn(context, 'Height', '175 cm'),
                Container(height: 40, width: 1, color: Theme.of(context).dividerColor),
                _buildStatColumn(context, 'Age', '28'),
              ],
            ),
            const SizedBox(height: 32),

            // Achievement Badges
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Achievements', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildBadge(context, '7 Day Streak', FontAwesomeIcons.fire, Colors.orangeAccent),
                  _buildBadge(context, 'Early Bird', FontAwesomeIcons.sun, Colors.amber),
                  _buildBadge(context, 'Marathon', FontAwesomeIcons.personRunning, AppTheme.primaryColor),
                  _buildBadge(context, '10k Steps', FontAwesomeIcons.shoePrints, Colors.blueAccent),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Settings/Options
            _buildOptionTile(context, 'Edit Profile', FontAwesomeIcons.userPen),
            _buildOptionTile(context, 'Fitness Goals', FontAwesomeIcons.bullseye),
            _buildOptionTile(context, 'Notifications', FontAwesomeIcons.bell),
            _buildOptionTile(context, 'Privacy & Security', FontAwesomeIcons.shieldHalved),
            const SizedBox(height: 24),
            
            // Logout
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
                  foregroundColor: Colors.redAccent,
                  elevation: 0,
                ),
                onPressed: () async {
                  await Provider.of<UserProvider>(context, listen: false).signOut();
                  if (context.mounted) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  }
                },
                child: const Text('Log Out'),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
      ],
    );
  }

  Widget _buildBadge(BuildContext context, String title, dynamic icon, Color color) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withValues(alpha: 0.5)),
            ),
            child: FaIcon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), maxLines: 2),
        ],
      ),
    );
  }

  Widget _buildOptionTile(BuildContext context, String title, dynamic icon) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: FaIcon(icon, size: 20, color: AppTheme.accentBlue),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}
