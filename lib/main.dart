import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ColorModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RGB Color Picker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ColorPickerScreen(),
    );
  }
}

class ColorModel extends ChangeNotifier {
  int _r = 127;
  int _g = 127;
  int _b = 127;

  int get r => _r;
  int get g => _g;
  int get b => _b;

  void updateColor({int? r, int? g, int? b}) {
    if (r != null) _r = r;
    if (g != null) _g = g;
    if (b != null) _b = b;

    notifyListeners();
  }

  Color get currentColor => Color.fromARGB(255, _r, _g, _b);
}


class ColorPickerScreen extends StatelessWidget {
  const ColorPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RGB Підбір Кольору')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: const [
            ColorPreviewWidget(),
            SizedBox(height: 30),
            ColorSliderSection(),
          ],
        ),
      ),
    );
  }
}

class ColorPreviewWidget extends StatelessWidget {
  const ColorPreviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colorModel = context.watch<ColorModel>();

    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: colorModel.currentColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'RGB(${colorModel.r}, ${colorModel.g}, ${colorModel.b})',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class ColorSliderSection extends StatelessWidget {
  const ColorSliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorModel = context.watch<ColorModel>();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSlider(
              label: 'Red',
              value: colorModel.r,
              color: Colors.red,
              onChanged: (val) => colorModel.updateColor(r: val.toInt()),
            ),
            _buildSlider(
              label: 'Green',
              value: colorModel.g,
              color: Colors.green,
              onChanged: (val) => colorModel.updateColor(g: val.toInt()),
            ),
            _buildSlider(
              label: 'Blue',
              value: colorModel.b,
              color: Colors.blue,
              onChanged: (val) => colorModel.updateColor(b: val.toInt()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider({
    required String label,
    required int value,
    required Color color,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: $value', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        Slider(
          value: value.toDouble(),
          min: 0,
          max: 255,
          activeColor: color,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
