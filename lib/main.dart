import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const BmiApp());
}

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
        primaryColor: const Color(0xFF0A0E21),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0E21),
          centerTitle: true,
        ),
      ),
      home: const BmiCalculatorScreen(),
    );
  }
}

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  
  double heightVal = 170; 
  double weightVal = 70;  
  
  bool isImperial = false;

  final TextEditingController _cmController = TextEditingController(text: "170");
  final TextEditingController _ftController = TextEditingController(text: "0");
  final TextEditingController _inController = TextEditingController(text: "0");
  final TextEditingController _weightController = TextEditingController(text: "70");

  double? bmiResult;
  String textResult = "";
  Color resultColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _syncControllers();
  }

  void _syncControllers() {
    if (isImperial) {
      int feet = (heightVal / 12).floor();
      int inches = (heightVal % 12).round();
      
      _ftController.text = feet.toString();
      _inController.text = inches.toString();
    } else {
      _cmController.text = heightVal.round().toString();
    }
    _weightController.text = weightVal.round().toString();
  }


  void onHeightSliderChange(double newValue) {
    setState(() {
      heightVal = newValue;
      _syncControllers();
    });
  }

  void onCmTextChange(String value) {
    double? val = double.tryParse(value);
    if (val != null) {
      setState(() {
        heightVal = val;
      });
    }
  }

  void onImperialTextChange(String _) {
    double ft = double.tryParse(_ftController.text) ?? 0;
    double inch = double.tryParse(_inController.text) ?? 0;
    
    setState(() {
      heightVal = (ft * 12) + inch;
    });
  }

  void onWeightSliderChange(double newValue) {
    setState(() {
      weightVal = newValue;
      _weightController.text = weightVal.round().toString();
    });
  }

  void onWeightTextChange(String value) {
    double? val = double.tryParse(value);
    if (val != null) {
      setState(() {
        weightVal = val;
      });
    }
  }

  void toggleUnit(bool value) {
    setState(() {
      isImperial = value;
      if (isImperial) {
        heightVal = heightVal / 2.54;
      } else {
        heightVal = heightVal * 2.54;
      }
      _syncControllers();
    });
  }

  void calculateBmi() {
    setState(() {
      double heightInMeters;

      if (isImperial) {
        double totalInches = heightVal;
        double heightInCm = totalInches * 2.54;
        heightInMeters = heightInCm / 100;
      } else {
        heightInMeters = heightVal / 100;
      }

      bmiResult = weightVal / pow(heightInMeters, 2);

      if (bmiResult! < 18.5) {
        textResult = "Underweight";
        resultColor = Colors.orangeAccent;
      } else if (bmiResult! >= 18.5 && bmiResult! <= 24.9) {
        textResult = "Normal Weight";
        resultColor = Colors.greenAccent;
      } else if (bmiResult! >= 25 && bmiResult! <= 29.9) {
        textResult = "Overweight";
        resultColor = Colors.orange;
      } else {
        textResult = "Obese";
        resultColor = Colors.redAccent;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator Pro')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFF1D1E33),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("HEIGHT", style: TextStyle(fontSize: 18, color: Colors.grey)),
                        Row(
                          children: [
                            Text("CM", style: TextStyle(color: isImperial ? Colors.grey : Colors.white)),
                            Switch(
                              value: isImperial, 
                              activeColor: Colors.pink,
                              onChanged: toggleUnit
                            ),
                            Text("FT/IN", style: TextStyle(color: isImperial ? Colors.white : Colors.grey)),
                          ],
                        )
                      ],
                    ),
                    
                    const SizedBox(height: 10),

                    if (isImperial) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          SizedBox(
                            width: 60,
                            child: TextField(
                              controller: _ftController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
                              decoration: const InputDecoration(border: InputBorder.none),
                              onChanged: onImperialTextChange,
                            ),
                          ),
                          const Text("ft", style: TextStyle(fontSize: 20, color: Colors.grey)),
                          const SizedBox(width: 20),
                          SizedBox(
                            width: 60,
                            child: TextField(
                              controller: _inController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
                              decoration: const InputDecoration(border: InputBorder.none),
                              onChanged: onImperialTextChange,
                            ),
                          ),
                          const Text("in", style: TextStyle(fontSize: 20, color: Colors.grey)),
                        ],
                      ),
                      Text(
                        "= ${heightVal.toStringAsFixed(1)} inches (${(heightVal * 2.54).toStringAsFixed(1)} cm)",
                        style: const TextStyle(color: Colors.greenAccent, fontSize: 14),
                      ),
                    ] else ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          SizedBox(
                            width: 120,
                            child: TextField(
                              controller: _cmController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.w900, color: Colors.white),
                              decoration: const InputDecoration(border: InputBorder.none),
                              onChanged: onCmTextChange,
                            ),
                          ),
                          const Text("cm", style: TextStyle(fontSize: 20, color: Colors.grey)),
                        ],
                      ),
                    ],

                    Slider(
                      min: isImperial ? 20.0 : 50.0,
                      max: isImperial ? 100.0 : 250.0,
                      value: heightVal.clamp(isImperial ? 20.0 : 50.0, isImperial ? 100.0 : 250.0),
                      activeColor: Colors.pink,
                      inactiveColor: Colors.grey,
                      onChanged: onHeightSliderChange,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFF1D1E33),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Text("WEIGHT (kg)", style: TextStyle(fontSize: 18, color: Colors.grey)),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        SizedBox(
                          width: 100,
                          child: TextField(
                            controller: _weightController,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 50, fontWeight: FontWeight.w900, color: Colors.white),
                            decoration: const InputDecoration(border: InputBorder.none),
                            onChanged: onWeightTextChange,
                          ),
                        ),
                        const Text("kg", style: TextStyle(fontSize: 20, color: Colors.grey)),
                      ],
                    ),
                    Slider(
                      value: weightVal.clamp(10.0, 200.0),
                      min: 10,
                      max: 200,
                      activeColor: Colors.pink,
                      inactiveColor: Colors.grey,
                      onChanged: onWeightSliderChange,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: calculateBmi,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text("CALCULATE BMI", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
              ),

              const SizedBox(height: 20),

              if (bmiResult != null)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D1E33),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        textResult.toUpperCase(),
                        style: TextStyle(
                          fontSize: 22, 
                          fontWeight: FontWeight.bold, 
                          color: resultColor
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        bmiResult!.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const Text(
                        "Normal BMI range: 18.5 - 25 kg/m2", 
                        style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}