import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ResultScreen extends StatelessWidget {
  final String crop, pest, location, notes, riskLevel;
  final double temperature, humidity, rainfall;

  const ResultScreen({
    super.key,
    required this.crop,
    required this.pest,
    required this.location,
    required this.temperature,
    required this.humidity,
    required this.rainfall,
    required this.notes,
    required this.riskLevel,
  });

  Color get _riskColor => riskLevel == 'High'
      ? Colors.red
      : riskLevel == 'Medium'
          ? Colors.orange
          : Colors.green;

  IconData get _riskIcon => riskLevel == 'High'
      ? Icons.warning_amber_rounded
      : riskLevel == 'Medium'
          ? Icons.info_outline
          : Icons.check_circle_outline;

  String get _recommendation {
    if (riskLevel == 'High')
      return '⚠️ Immediate action required!\n\n• Apply appropriate fungicide/pesticide within 24–48 hours\n• Consult your local agricultural officer\n• Isolate affected crop rows if possible\n• Monitor fields every day this week';
    if (riskLevel == 'Medium')
      return '🔍 Moderate risk detected.\n\n• Increase field monitoring to every 2 days\n• Consider preventive spray as precaution\n• Check neighboring fields for spread\n• Record observations for future reference';
    return '✅ Conditions are favorable.\n\n• Continue regular monitoring schedule\n• Maintain current irrigation levels\n• No pesticide action needed right now\n• Re-survey after 7 days';
  }

  List<Map<String, String>> get _cropTips {
    const tips = {
      'Rice': [
        'Keep field flooded 5–10 cm deep',
        'Watch for brown plant hopper after rains',
        'Avoid excess nitrogen fertilizer'
      ],
      'Cotton': [
        'Spray neem oil for whitefly control',
        'Remove and destroy infested shoots',
        'Irrigate every 10–15 days'
      ],
      'Wheat': [
        'Apply irrigation at crown root stage',
        'Watch for yellow/brown rust',
        'Harvest before moisture exceeds 14%'
      ],
      'Maize': [
        'Apply fertilizer in 3 splits',
        'Watch for fall armyworm early',
        'Ensure proper drainage'
      ],
      'Sugarcane': [
        'Intercrop with legumes',
        'Monitor for top borer in March–May',
        'Ratoon crops need extra potash'
      ],
      'Groundnut': [
        'Inoculate seeds with Rhizobium',
        'Watch for tikka leaf spot',
        'Harvest at 110–120 days'
      ],
    };
    final list =
        tips[crop] ?? ['Monitor regularly', 'Consult local agri officer'];
    return list.map((t) => {'tip': t}).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prediction Result')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          // Risk badge
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: _riskColor.withOpacity(0.08),
              border: Border.all(color: _riskColor, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(children: [
              Icon(_riskIcon, size: 64, color: _riskColor),
              const SizedBox(height: 12),
              Text('$riskLevel Risk',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: _riskColor)),
              Text('for $crop • $location',
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
            ]),
          ),
          const SizedBox(height: 16),

          // Summary
          _card(
              '📋 Survey Summary',
              Column(children: [
                _row(Icons.grass, 'Crop', crop),
                _row(Icons.bug_report, 'Pest Observed', pest),
                _row(Icons.location_on, 'Location', location),
                _row(Icons.thermostat, 'Temperature',
                    '${temperature.toInt()}°C'),
                _row(Icons.water_drop, 'Humidity', '${humidity.toInt()}%'),
                _row(Icons.grain, 'Rainfall', '${rainfall.toInt()} mm'),
                if (notes.isNotEmpty) _row(Icons.notes, 'Notes', notes),
              ])),
          const SizedBox(height: 14),

          // Recommendation
          _card(
              '💡 Recommendations',
              Text(_recommendation,
                  style: const TextStyle(fontSize: 14, height: 1.7))),
          const SizedBox(height: 14),

          // Crop-specific tips
          _card(
              '🌿 $crop Care Tips',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _cropTips
                    .map((t) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.arrow_right,
                                    color: AppTheme.primary),
                                const SizedBox(width: 6),
                                Expanded(
                                    child: Text(t['tip']!,
                                        style: const TextStyle(fontSize: 13))),
                              ]),
                        ))
                    .toList(),
              )),
          const SizedBox(height: 20),

          Row(children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
                icon: const Icon(Icons.home),
                label: const Text('Home'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.refresh),
                label: const Text('New Survey'),
                style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
          ]),
        ]),
      ),
    );
  }

  Widget _card(String title, Widget child) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(height: 20),
          child,
        ]),
      );

  Widget _row(IconData icon, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Icon(icon, size: 18, color: AppTheme.primary),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: Colors.grey)),
          const Spacer(),
          Flexible(
              child: Text(value,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  textAlign: TextAlign.right)),
        ]),
      );
}
