import 'package:material_ui/material_ui.dart';
import 'package:task7/view/screen/bmi/bmi_calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BmiCalculator(),
    );
  }
}