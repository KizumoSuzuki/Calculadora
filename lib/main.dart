
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _expression = '';
  String _result = '';

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _expression = '';
        _result = '';
      } else if (buttonText == '=') {
        try {
          Parser p = Parser();
          Expression exp = p.parse(_expression);
          ContextModel cm = ContextModel();
          _result = exp.evaluate(EvaluationType.REAL, cm).toString();
        } catch (e) {
          _result = 'Error';
        }
      } else {
        _expression += buttonText;
      }
    });
  }

  Widget _buildButton(String buttonText,
      {Color textColor = Colors.black, Color backgroundColor = Colors.white}) {
    return Expanded(
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: textColor,
          backgroundColor: backgroundColor,
          padding: const EdgeInsets.all(24.0),
          side: const BorderSide(color: Colors.grey, width: 0.5),
        ),
        onPressed: () => _buttonPressed(buttonText),
        child: Text(
          buttonText,
          style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scientific Calculator'),
      ),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
            child: Text(_expression,
                style: const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold)),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
            child: Text(_result,
                style: const TextStyle(
                    fontSize: 48.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue)),
          ),
          const Expanded(
            child: Divider(),
          ),
          Column(
            children: [
               Row(
                children: <Widget>[
                  _buildButton('sin(', textColor: Colors.blue),
                  _buildButton('cos(', textColor: Colors.blue),
                  _buildButton('tan(', textColor: Colors.blue),
                  _buildButton('log(', textColor: Colors.blue),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton('(', textColor: Colors.blue),
                  _buildButton(')', textColor: Colors.blue),
                  _buildButton('^', textColor: Colors.blue),
                  _buildButton('sqrt(', textColor: Colors.blue),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton('7'),
                  _buildButton('8'),
                  _buildButton('9'),
                  _buildButton('/', textColor: Colors.blue),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton('4'),
                  _buildButton('5'),
                  _buildButton('6'),
                  _buildButton('*', textColor: Colors.blue),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton('1'),
                  _buildButton('2'),
                  _buildButton('3'),
                  _buildButton('-', textColor: Colors.blue),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton('.'),
                  _buildButton('0'),
                  _buildButton('C', textColor: Colors.red),
                  _buildButton('+', textColor: Colors.blue),
                ],
              ),
              Row(
                children: <Widget>[
                  _buildButton('=', backgroundColor: Colors.blue, textColor: Colors.white),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
