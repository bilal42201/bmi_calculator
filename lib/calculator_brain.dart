import 'dart:math';

class CalculatorBrain {
  final int height; // Height in cm
  final int weight; // Weight in kg

  // Constructor with required parameters
  CalculatorBrain({required this.height, required this.weight});

  late final double _bmi; // Declare _bmi as late

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult() {
    if (_bmi >= 25) {
      return 'Overweight';
    } else if (_bmi > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  String getInterpretation() {
    if (_bmi >= 25) {
      return "You have a higher body weight. Try to exercise more.";
    } else if (_bmi > 18.5) {
      return "You have a normal weight. Good job!";
    } else {
      return "You have a lower than normal body weight. You can eat more.";
    }
  }
}
