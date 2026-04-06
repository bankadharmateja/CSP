import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';
import 'result_screen.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});
  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  String? _selectedCrop;
  String? _selectedPest;
  String? _selectedLocation;
  double _humidity = 45;
  double _temperature = 28;
  double _rainfall = 5;
  final _notesController = TextEditingController();

  final List<String> _crops = [
    'Rice',
    'Wheat',
    'Cotton',
    'Sugarcane',
    'Maize',
    'Groundnut'
  ];
  final List<String> _pests = [
    'None Observed',
    'Aphids',
    'Whitefly',
    'Stem Borer',
    'Leaf Spot',
    'Blight',
    'Root Rot'
  ];
  final List<String> _locations = [
    'Guntur',
    'Nambur',
    'Tenali',
    'Narasaraopet',
    'Bapatla',
    'Mangalagiri',
    'Ponnur',
    'Sattenapalle'
  ];

  /// Fixed risk logic — balanced thresholds with crop-specific rules
  String _calculateRisk() {
    int score = 0;

    // Pest observed adds risk
    if (_selectedPest != null && _selectedPest != 'None Observed') {
      if (['Blight', 'Root Rot'].contains(_selectedPest))
        score += 3;
      else if (['Stem Borer', 'Leaf Spot'].contains(_selectedPest))
        score += 2;
      else
        score += 1; // Aphids, Whitefly
    }

    // Temperature scoring
    if (_temperature > 40)
      score += 3;
    else if (_temperature > 35)
      score += 2;
    else if (_temperature > 32) score += 1;

    // Humidity scoring
    if (_humidity > 80)
      score += 3;
    else if (_humidity > 70)
      score += 2;
    else if (_humidity > 60) score += 1;

    // Rainfall scoring
    if (_rainfall > 100)
      score += 2;
    else if (_rainfall > 50) score += 1;

    // Crop-specific sensitivity
    if (_selectedCrop == 'Rice' && _humidity > 65) score += 1;
    if (_selectedCrop == 'Wheat' && _temperature > 33) score += 1;
    if (_selectedCrop == 'Cotton' && _humidity > 75) score += 1;

    if (score >= 5) return 'High';
    if (score >= 2) return 'Medium';
    return 'Low';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Survey')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('📋 Crop Information'),
            const SizedBox(height: 12),
            _dropdownField('Select Crop Type', _crops, _selectedCrop,
                (val) => setState(() => _selectedCrop = val)),
            const SizedBox(height: 12),
            _dropdownField('Observed Pest / Disease', _pests, _selectedPest,
                (val) => setState(() => _selectedPest = val)),
            const SizedBox(height: 12),
            _dropdownField('Select Location', _locations, _selectedLocation,
                (val) => setState(() => _selectedLocation = val)),
            const SizedBox(height: 24),

            _sectionTitle('🌡️ Environmental Conditions'),
            const SizedBox(height: 12),
            _sliderCard(
                'Temperature',
                '${_temperature.toInt()}°C',
                Icons.thermostat,
                Colors.orange,
                _temperature,
                10,
                50,
                (v) => setState(() => _temperature = v)),
            const SizedBox(height: 12),
            _sliderCard(
                'Humidity',
                '${_humidity.toInt()}%',
                Icons.water_drop,
                Colors.blue,
                _humidity,
                0,
                100,
                (v) => setState(() => _humidity = v)),
            const SizedBox(height: 12),
            _sliderCard(
                'Rainfall',
                '${_rainfall.toInt()} mm',
                Icons.grain,
                Colors.teal,
                _rainfall,
                0,
                200,
                (v) => setState(() => _rainfall = v)),
            const SizedBox(height: 24),

            _sectionTitle('📝 Farmer Notes'),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Describe observations (optional)...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),

            // Live risk preview
            const SizedBox(height: 24),
            _sectionTitle('⚡ Live Risk Preview'),
            const SizedBox(height: 10),
            _liveRiskPreview(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          onPressed: () {
            if (_selectedCrop == null ||
                _selectedPest == null ||
                _selectedLocation == null) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Please fill Crop, Pest and Location')));
              return;
            }
            final risk = _calculateRisk();
            // Save to history
            AppData.surveyHistory.insert(0, {
              'crop': _selectedCrop!,
              'risk': risk,
              'date': _formattedDate(),
              'location': _selectedLocation!,
              'pest': _selectedPest!,
              'temperature': _temperature,
              'humidity': _humidity,
              'rainfall': _rainfall,
              'notes': _notesController.text,
            });
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => ResultScreen(
                          crop: _selectedCrop!,
                          pest: _selectedPest!,
                          location: _selectedLocation!,
                          temperature: _temperature,
                          humidity: _humidity,
                          rainfall: _rainfall,
                          notes: _notesController.text,
                          riskLevel: risk,
                        )));
          },
          icon: const Icon(Icons.analytics),
          label: const Text('Predict Risk', style: TextStyle(fontSize: 16)),
        ),
      ),
    );
  }

  Widget _liveRiskPreview() {
    final risk = _calculateRisk();
    final color = risk == 'High'
        ? Colors.red
        : risk == 'Medium'
            ? Colors.orange
            : Colors.green;
    final icon = risk == 'High'
        ? Icons.warning_amber_rounded
        : risk == 'Medium'
            ? Icons.info_outline
            : Icons.check_circle_outline;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Current Risk Level',
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(risk,
                  style: TextStyle(
                      color: color, fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          Text('Adjust sliders\nto update',
              style: const TextStyle(color: Colors.grey, fontSize: 11),
              textAlign: TextAlign.right),
        ],
      ),
    );
  }

  String _formattedDate() {
    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  Widget _sectionTitle(String t) => Text(t,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold));

  Widget _dropdownField(String hint, List<String> items, String? value,
      ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Text(hint, style: const TextStyle(color: Colors.grey)),
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppTheme.primary),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _sliderCard(String label, String value, IconData icon, Color color,
      double current, double min, double max, ValueChanged<double> onChanged) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(children: [
        Row(children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(value,
                style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          )
        ]),
        Slider(
            value: current,
            min: min,
            max: max,
            activeColor: color,
            onChanged: onChanged),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${min.toInt()}',
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
            Text('${max.toInt()}',
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        )
      ]),
    );
  }
}
