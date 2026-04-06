import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';
import 'survey_screen.dart';
import 'alerts_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import 'crop_tips_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      _HomeTab(onRefresh: () => setState(() {})),
      const AlertsScreen(),
      const HistoryScreen(),
    ];
    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppTheme.primary,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications),
              label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  final VoidCallback onRefresh;
  const _HomeTab({required this.onRefresh});

  int get _totalSurveys => AppData.surveyHistory.length;
  int get _highRiskCount =>
      AppData.surveyHistory.where((s) => s['risk'] == 'High').length;
  String get _avgRisk {
    if (AppData.surveyHistory.isEmpty) return 'N/A';
    int high = _highRiskCount;
    int med = AppData.surveyHistory.where((s) => s['risk'] == 'Medium').length;
    if (high > med) return 'High';
    if (med > 0) return 'Medium';
    return 'Low';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('AgroSense'),
        actions: [
          IconButton(
            icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: AppTheme.primary)),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ProfileScreen())),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Greeting
          const Text('Good Morning, Farmer! 🌱',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20))),
          const SizedBox(height: 4),
          const Text("Check today's field status",
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),

          // Weather Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [AppTheme.primary, Color(0xFF388E3C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: AppTheme.primary.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6))
              ],
            ),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.wb_sunny, color: Colors.amber, size: 30),
                SizedBox(width: 10),
                Text("Today's Weather",
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
              ]),
              const SizedBox(height: 12),
              const Text('32°C  •  Guntur, AP',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(children: [
                _weatherChip(Icons.water_drop, '72% Humidity'),
                const SizedBox(width: 12),
                _weatherChip(Icons.grain, '12mm Rainfall'),
                const SizedBox(width: 12),
                _weatherChip(Icons.air, 'SE Wind 14km/h'),
              ]),
            ]),
          ),
          const SizedBox(height: 20),

          // Stats Row
          const Text('Statistics',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(children: [
            _statCard('Total\nSurveys', '$_totalSurveys', Icons.assignment,
                Colors.blue),
            const SizedBox(width: 10),
            _statCard('High Risk\nAlerts', '$_highRiskCount',
                Icons.warning_amber, Colors.red),
            const SizedBox(width: 10),
            _statCard('Avg\nRisk', _avgRisk, Icons.analytics, Colors.purple),
          ]),
          const SizedBox(height: 20),

          // Risk Overview
          const Text('Risk Overview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(children: [
            _riskCard('Fungal Risk', 'High', Colors.red),
            const SizedBox(width: 12),
            _riskCard('Pest Risk', 'Medium', Colors.orange),
            const SizedBox(width: 12),
            _riskCard('Crop Health', 'Good', Colors.green),
          ]),
          const SizedBox(height: 20),

          // Quick Actions
          const Text('Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _actionCard(
                  context, Icons.assignment_add, 'New Survey', AppTheme.primary,
                  () async {
                await Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SurveyScreen()));
                onRefresh();
              }),
              _actionCard(
                  context,
                  Icons.eco,
                  'Crop Tips',
                  Colors.teal,
                  () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CropTipsScreen()))),
              _actionCard(context, Icons.notifications_active, 'View Alerts',
                  Colors.red, () {}),
              _actionCard(
                  context,
                  Icons.settings,
                  'Settings',
                  Colors.grey,
                  () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ProfileScreen()))),
            ],
          ),
          const SizedBox(height: 20),

          // Recent survey
          if (AppData.surveyHistory.isNotEmpty) ...[
            const Text('Latest Survey',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _recentSurveyCard(AppData.surveyHistory.first),
          ]
        ]),
      ),
    );
  }

  Widget _weatherChip(IconData icon, String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.white24, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 11)),
        ]),
      );

  Widget _statCard(String label, String value, IconData icon, Color color) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),
          child: Column(children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            Text(label,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
                textAlign: TextAlign.center),
          ]),
        ),
      );

  Widget _riskCard(String label, String level, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            border: Border.all(color: color.withOpacity(0.4)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(children: [
            Text(level,
                style: TextStyle(
                    color: color, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
                textAlign: TextAlign.center),
          ]),
        ),
      );

  Widget _actionCard(BuildContext context, IconData icon, String label,
          Color color, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: const Offset(0, 4))
            ],
          ),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.12), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(label,
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ]),
        ),
      );

  Widget _recentSurveyCard(Map<String, dynamic> s) {
    final color = s['risk'] == 'High'
        ? Colors.red
        : s['risk'] == 'Medium'
            ? Colors.orange
            : Colors.green;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.grass, color: AppTheme.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s['crop'],
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text('${s['date']}  •  ${s['location']}',
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
          if ((s['notes'] as String).isNotEmpty)
            Text(s['notes'],
                style: const TextStyle(fontSize: 11, color: Colors.grey),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
        ])),
        Chip(
          label: Text(s['risk'],
              style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          backgroundColor: color.withOpacity(0.1),
          side: BorderSide(color: color.withOpacity(0.3)),
        ),
      ]),
    );
  }
}
