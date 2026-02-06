import 'package:flutter/material.dart';

void main() {
  runApp(BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI & Diet Plan Calculator',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  @override
  _BMIScreenState createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final weightController = TextEditingController();
  final heightController = TextEditingController();

  String result = '';
  String dietPlan = '';

  void calculateBMI() {
    double weight = double.tryParse(weightController.text) ?? 0;
    double heightCm = double.tryParse(heightController.text) ?? 0;

    if (weight <= 0 || heightCm <= 0) {
      setState(() {
        result = 'Please enter valid weight and height.';
        dietPlan = '';
      });
      return;
    }

    double heightM = heightCm / 100;
    double bmi = weight / (heightM * heightM);

    String category = '';
    String plan = '';

    if (bmi < 18.5) {
      category = 'Underweight';
      plan = 'High-calorie diet:\n- Add nuts, dairy, lean meats, and healthy oils.\n- Eat 5-6 small meals a day.\n- Include shakes and smoothies.';
    } else if (bmi < 24.9) {
      category = 'Normal weight';
      plan = 'Balanced diet:\n- Continue healthy eating.\n- Include fruits, vegetables, whole grains, and lean protein.\n- Stay active.';
    } else if (bmi < 29.9) {
      category = 'Overweight';
      plan = 'Calorie control:\n- Reduce sugar & processed food.\n- Eat more fiber.\n- Focus on vegetables and portion control.';
    } else {
      category = 'Obese';
      plan = 'Strict diet:\n- Avoid junk food.\n- Follow low-carb, low-sugar meal plans.\n- Consult a nutritionist for a detailed plan.';
    }

    setState(() {
      result = 'Your BMI is ${bmi.toStringAsFixed(2)}\nCategory: $category';
      dietPlan = plan;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI & Diet Plan')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: weightController,
                decoration: InputDecoration(labelText: 'Weight (kg)'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: heightController,
                decoration: InputDecoration(labelText: 'Height (cm)'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: calculateBMI,
                child: Text('Calculate BMI & Get Diet Plan'),
              ),
              SizedBox(height: 20),
              Text(
                result,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              Text(
                dietPlan,
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
