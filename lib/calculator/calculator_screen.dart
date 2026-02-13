import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen>{

  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();


  String result = 'Result: ';


  //1st function
void addNumbers() {
  if(_controller1.text.isEmpty) _controller1.text = '0';
  if(_controller2.text.isEmpty) _controller2.text = '0';

  double number1 = double.tryParse(_controller1.text) ?? 0;
  double number2 = double.tryParse(_controller2.text) ?? 0;

  double sum = number1 + number2;

  setState(() {
    result = 'Result: $sum';
  });
}

//2ns function
void subtractNumbers() {
  if(_controller1.text.isEmpty) _controller1.text = '0';
  if(_controller2.text.isEmpty) _controller2.text = '0';

  double number1 = double.tryParse(_controller1.text) ?? 0;
  double number2 = double.tryParse(_controller2.text) ?? 0;

  double difference = number1 - number2;
  setState(() {
    result = 'Result: $difference';
  });
}

//3rd function
void multiplyNumbers() {
  if(_controller1.text.isEmpty) _controller1.text = '0';
  if(_controller2.text.isEmpty) _controller2.text = '0';

  double number1 = double.tryParse(_controller1.text) ?? 0;
  double number2 = double.tryParse(_controller2.text) ?? 0;

  double product = number1 * number2;

  setState(() {
    result = 'Result: $product';
  });
}
  //4th function
  void divideNumbers() {
    if(_controller1.text.isEmpty) _controller1.text = '0';
    if(_controller2.text.isEmpty) _controller2.text = '0';

    double number1 = double.tryParse(_controller1.text) ?? 0;
    double number2 = double.tryParse(_controller2.text) ?? 0;

    if (number2 != 0) {
      double quotient = number1 / number2;
      setState(() {
        result = 'Result: $quotient';
      });
    } else {
      setState(() {
        result = 'Error: Division by zero';
      });
    }
  }
  //5th function
  void clearFields() {
    _controller1.clear();
    _controller2.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });

    setState(() {
      result = 'Result: ';
    });
  }
  
  
  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context){
    return Padding(padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller1,
              decoration: const InputDecoration(
                labelText: 'Enter first number',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller2,
              decoration: const InputDecoration(
                labelText: 'Enter second number',
                  border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: addNumbers,
                    child: const Text('+'),
                ),
                ElevatedButton(onPressed: subtractNumbers,
                    child: const Text('-'),
                ),
                ElevatedButton(onPressed: multiplyNumbers,
                    child: const Text('*'),
                ),
                ElevatedButton(onPressed: divideNumbers,
                    child: const Text('/'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: clearFields,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrange,
              foregroundColor: Colors.white,
            ),
            child: const Text('C'),
            ),
            Container(
              margin: EdgeInsets.only(top: 30),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(result,
              style: TextStyle(fontSize: 20,
                  fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
    );
}
}
