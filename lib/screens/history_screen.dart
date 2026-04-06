import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = AppData.surveyHistory;
    return Scaffold(
      appBar: AppBar(title: const Text('Survey History')),
      body: history.isEmpty
          ? const Center(child: Text('No surveys yet. Submit one!'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              itemBuilder: (context, i) {
                final h = history[i];
                final color = h['risk'] == 'High'
                    ? Colors.red
                    : h['risk'] == 'Medium'
                        ? Colors.orange
                        : Colors.green;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 6)
                    ],
                  ),
                  child: Row(children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          shape: BoxShape.circle),
                      child: const Icon(Icons.grass, color: AppTheme.primary),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(h['crop'],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('${h['date']}  •  ${h['location']}',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12)),
                        if ((h['notes'] as String).isNotEmpty)
                          Text(h['notes'],
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                      ],
                    )),
                    Chip(
                      label: Text(h['risk'],
                          style: TextStyle(
                              color: color, fontWeight: FontWeight.bold)),
                      backgroundColor: color.withOpacity(0.1),
                      side: BorderSide(color: color.withOpacity(0.3)),
                    ),
                  ]),
                );
              },
            ),
    );
  }
}
