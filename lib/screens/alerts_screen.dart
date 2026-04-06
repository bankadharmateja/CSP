import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  final List<Map<String, dynamic>> _alerts = const [
    {
      'title': 'High Fungal Risk',
      'crop': 'Rice',
      'level': 'High',
      'date': 'Today, 9:00 AM',
      'icon': Icons.warning_amber,
    },
    {
      'title': 'Aphid Infestation Likely',
      'crop': 'Cotton',
      'level': 'Medium',
      'date': 'Yesterday',
      'icon': Icons.bug_report,
    },
    {
      'title': 'Blight Alert',
      'crop': 'Wheat',
      'level': 'High',
      'date': '2 days ago',
      'icon': Icons.local_fire_department,
    },
    {
      'title': 'Humidity Spike',
      'crop': 'Maize',
      'level': 'Low',
      'date': '3 days ago',
      'icon': Icons.water_drop,
    },
    {
      'title': 'Stem Borer Warning',
      'crop': 'Sugarcane',
      'level': 'Medium',
      'date': '4 days ago',
      'icon': Icons.pest_control,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _alerts.length,
        itemBuilder: (context, index) {
          final alert = _alerts[index];
          final level = alert['level'] as String;
          final color = level == 'High'
              ? Colors.red
              : level == 'Medium'
                  ? Colors.orange
                  : Colors.green;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withOpacity(0.3)),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(alert['icon'] as IconData,
                      color: color, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alert['title'] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        'Crop: ${alert['crop']}  •  ${alert['date']}',
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    alert['level'] as String,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
