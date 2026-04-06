import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CropTipsScreen extends StatelessWidget {
  const CropTipsScreen({super.key});

  final List<Map<String, dynamic>> _crops = const [
    {
      'name': 'Rice',
      'icon': '🌾',
      'season': 'Kharif (Jun–Nov)',
      'tips': [
        'Maintain 5–10 cm water level during vegetative stage',
        'Apply basal dose of NPK before transplanting',
        'Watch for brown plant hopper after heavy rains',
        'Drain field 10–15 days before harvest',
      ],
      'diseases': ['Blast', 'Bacterial Blight', 'Sheath Rot'],
      'color': Colors.green,
    },
    {
      'name': 'Cotton',
      'icon': '🌿',
      'season': 'Kharif (May–Dec)',
      'tips': [
        'Spray neem oil (3%) for whitefly and aphid control',
        'Remove and destroy pink bollworm-infested bolls',
        'Irrigate every 10–15 days during boll formation',
        'Apply potash to improve fiber quality',
      ],
      'diseases': ['Wilt', 'Root Rot', 'Leaf Curl Virus'],
      'color': Colors.blue,
    },
    {
      'name': 'Wheat',
      'icon': '🌻',
      'season': 'Rabi (Oct–Mar)',
      'tips': [
        'Sow at optimal depth of 5–6 cm',
        'Apply first irrigation at crown root stage (21 days)',
        'Watch for yellow rust and brown rust',
        'Harvest when grain moisture is below 14%',
      ],
      'diseases': ['Yellow Rust', 'Powdery Mildew', 'Loose Smut'],
      'color': Colors.amber,
    },
    {
      'name': 'Maize',
      'icon': '🌽',
      'season': 'Kharif & Rabi',
      'tips': [
        'Apply fertilizer in 3 equal splits',
        'Scout for fall armyworm in whorl stage',
        'Ensure proper drainage to prevent root rot',
        'Detassel for hybrid seed production',
      ],
      'diseases': ['Fall Armyworm', 'Downy Mildew', 'Turcicum Blight'],
      'color': Colors.orange,
    },
    {
      'name': 'Sugarcane',
      'icon': '🎋',
      'season': 'Year-round',
      'tips': [
        'Intercrop with legumes to improve soil health',
        'Monitor for top borer activity during March–May',
        'Apply extra potash for ratoon crops',
        'Trash mulching conserves moisture',
      ],
      'diseases': ['Red Rot', 'Smut', 'Grassy Shoot Disease'],
      'color': Colors.purple,
    },
    {
      'name': 'Groundnut',
      'icon': '🥜',
      'season': 'Kharif & Rabi',
      'tips': [
        'Inoculate seeds with Rhizobium before sowing',
        'Apply gypsum at pegging stage for calcium',
        'Watch for tikka leaf spot and rust',
        'Harvest at 110–120 days for best yield',
      ],
      'diseases': ['Tikka Leaf Spot', 'Stem Rot', 'Bud Necrosis'],
      'color': Colors.brown,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crop Care Tips')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _crops.length,
        itemBuilder: (context, i) {
          final crop = _crops[i];
          return _CropCard(crop: crop);
        },
      ),
    );
  }
}

class _CropCard extends StatefulWidget {
  final Map<String, dynamic> crop;
  const _CropCard({required this.crop});
  @override
  State<_CropCard> createState() => _CropCardState();
}

class _CropCardState extends State<_CropCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final crop = widget.crop;
    final color = crop['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(children: [
        // Header
        InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                    child: Text(crop['icon'],
                        style: const TextStyle(fontSize: 26))),
              ),
              const SizedBox(width: 14),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(crop['name'],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 17)),
                  Text(crop['season'],
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              )),
              Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                  color: color),
            ]),
          ),
        ),
        // Expanded content
        if (_expanded) ...[
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('💡 Care Tips',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: color, fontSize: 14)),
              const SizedBox(height: 8),
              ...(crop['tips'] as List<String>).map((t) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.arrow_right, color: color, size: 18),
                          Expanded(
                              child: Text(t,
                                  style: const TextStyle(fontSize: 13))),
                        ]),
                  )),
              const SizedBox(height: 12),
              Text('⚠️ Common Diseases',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: color, fontSize: 14)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: (crop['diseases'] as List<String>)
                    .map((d) => Chip(
                          label: Text(d,
                              style: TextStyle(fontSize: 12, color: color)),
                          backgroundColor: color.withOpacity(0.1),
                          side: BorderSide(color: color.withOpacity(0.3)),
                          padding: EdgeInsets.zero,
                        ))
                    .toList(),
              ),
            ]),
          ),
        ]
      ]),
    );
  }
}
