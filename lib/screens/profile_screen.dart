import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _teluguMode = false;
  bool _notificationsOn = true;
  String _selectedDistrict = 'Guntur';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          // Avatar
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
            ),
            child: Column(children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppTheme.primary.withOpacity(0.15),
                child:
                    const Icon(Icons.person, size: 50, color: AppTheme.primary),
              ),
              const SizedBox(height: 12),
              const Text('Banka Dharma Teja',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Text('+91 98765 43210',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 8),
              Chip(
                label: const Text('Registered Farmer',
                    style: TextStyle(color: AppTheme.primary)),
                backgroundColor: AppTheme.primary.withOpacity(0.1),
              )
            ]),
          ),
          const SizedBox(height: 16),

          // Settings
          _settingsCard('Preferences', [
            _switchTile(
                'Telugu Language',
                'Switch UI to Telugu',
                Icons.language,
                _teluguMode,
                (v) => setState(() => _teluguMode = v)),
            _switchTile(
                'Push Notifications',
                'Get pest alerts',
                Icons.notifications,
                _notificationsOn,
                (v) => setState(() => _notificationsOn = v)),
          ]),
          const SizedBox(height: 12),

          _settingsCard('Location', [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(children: [
                const Icon(Icons.location_on, color: AppTheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedDistrict,
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: [
                      'Guntur',
                      'Nambur',
                      'Tenali',
                      'Bapatla',
                      'Mangalagiri'
                    ]
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedDistrict = v!),
                  ),
                ),
              ]),
            ),
          ]),
          const SizedBox(height: 12),

          _settingsCard('About', [
            _infoTile(Icons.info_outline, 'App Version', '1.0.0'),
            _infoTile(Icons.school, 'Institution', 'VVIT, Nambur'),
            _infoTile(Icons.person_outline, 'Roll No', '22BQ1A4206'),
          ]),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (r) => false),
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text('Logout',
                  style: TextStyle(color: Colors.red, fontSize: 16)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          )
        ]),
      ),
    );
  }

  Widget _settingsCard(String title, List<Widget> children) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                    fontSize: 13)),
          ),
          ...children,
        ]),
      );

  Widget _switchTile(String title, String subtitle, IconData icon, bool value,
          ValueChanged<bool> onChanged) =>
      ListTile(
        leading: Icon(icon, color: AppTheme.primary),
        title: Text(title),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: Switch(
            value: value, activeColor: AppTheme.primary, onChanged: onChanged),
      );

  Widget _infoTile(IconData icon, String title, String value) => ListTile(
        leading: Icon(icon, color: AppTheme.primary),
        title: Text(title),
        trailing: Text(value, style: const TextStyle(color: Colors.grey)),
      );
}
