import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = '0';
  String _output = '0';
  double num1 = 0;
  double num2 = 0;
  String operand = '';

  void buttonPressed(String buttonText) {
    if (buttonText == "C") {
      //clear current input
      _output = '0';
      output = _output;
    } else if (buttonText == "AC") {
      _output = '0';
      output = _output;
      num1 = 0;
      num2 = 0;
      operand = '';
    } else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "*" ||
        buttonText == "/") {
      num1 = double.parse(output);
      operand = buttonText;
      _output = '0';
    } else if (buttonText == '=') {
      num2 = double.parse(output);
      switch (operand) {
        case '+':
          _output = (num1 + num2).toString();
          break;
        case '-':
          _output = (num1 - num2).toString();
          break;
        case '*':
          _output = (num1 * num2).toString();
          break;
        case '/':
          _output = (num1 / num2).toString();
          break;
      }

      num1 = 0;
      num2 = 0;
      operand = '';
    } else if (buttonText == '%') {
      double value = double.tryParse(_output) ?? 0;
      value = value / 100;
      _output = value.toString();
      output = _output;
    } else {
      _output += buttonText;
    }
    output = _output;
    setState(() {
      output = double.parse(
        _output,
      ).toStringAsFixed(2).replaceAll(RegExp(r'\.00$'), '');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Calculator App', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[850],
      ),

      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(vertical:60, horizontal: 12),
            child: Text(
              output,
              style: TextStyle(fontSize: 80, color: Colors.white),
            ),
          ),

          Divider(color: Colors.grey, thickness: 2),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    buildButton("AC", Colors.blueAccent),
                    buildButton("C", Colors.grey[800]!),
                    buildButton("%", Colors.grey[800]!),
                    buildButton("/", Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    buildButton("7", Colors.grey[800]!),
                    buildButton("8", Colors.grey[800]!),
                    buildButton("9", Colors.grey[800]!),
                    buildButton("*", Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4", Colors.grey[800]!),
                    buildButton("5", Colors.grey[800]!),
                    buildButton("6", Colors.grey[800]!),
                    buildButton("-", Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1", Colors.grey[800]!),
                    buildButton("2", Colors.grey[800]!),
                    buildButton("3", Colors.grey[800]!),
                    buildButton("+", Colors.orangeAccent),
                  ],
                ),
                Row(
                  children: [
                    buildButton("0", Colors.grey[800]!),
                    buildButton(".", Colors.grey[800]!),
                    buildButton("00", Colors.grey[800]!),
                    buildButton("=", Colors.orangeAccent),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(String buttonText, Color buttonColor) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(25),
            backgroundColor: buttonColor,
            shape: CircleBorder(),
          ),
          onPressed: () {
            buttonPressed(buttonText);
          },
          child: Text(
            buttonText,
            style: TextStyle(fontSize: 35, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
