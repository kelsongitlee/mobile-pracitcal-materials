import 'package:flutter/material.dart';
// access math library for pow function
import 'dart:math';

import 'info.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  //declare local variable

  double _bmi = 0.0;
  double _weight = 0.0;
  double _height = 0.0;

  // one input variable must type with one input controller
  String _bmiOutput='';
  String _bmiImage = 'assets/images/empty.png';

  //controller data type from user input, ALWAYS string
  final TextEditingController _weightCtrl = TextEditingController();
  final TextEditingController _heightCtrl = TextEditingController();


  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Input Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  //step 3
  void _calculateBMI() {
    //convert to double datatype
    final weightInput = double.tryParse(_weightCtrl.text);
    final heightInput = double.tryParse(_heightCtrl.text);

    // Validate input
    if (weightInput == null || heightInput == null) {
      _showError('Please enter valid numbers for weight and height.');
      return;
    }
    if (weightInput <= 0 || heightInput > 300) {
      _showError('Weight must be between 1 and 300 kg.');
      return;
    }
    if (weightInput <= 0.5 || heightInput > 2.5) {
      _showError('Height must be between 0.5 and 2.5 meters.');
      return;
    }

    _weight = weightInput;
    _height = heightInput;


    _bmi = _weight / pow(_height, 2);

    setState(() {
      if(_bmi<18.5){
        _bmiImage ='assets/images/empty.png';
        _bmiOutput = '${_bmi.toStringAsFixed(2)} [Underweight]';
      }else if(_bmi>=25){
        _bmiImage = 'assets/images/over.png';
        _bmiOutput = '${_bmi.toStringAsFixed(2)} [Overweight]';
      }else{
        _bmiImage = 'assets/images/normal.png';
        _bmiOutput = '${_bmi.toStringAsFixed(2)} [Normal]';
      }
    });
  }

  //step 4: clears inputs and resets BMI values to default without leftover data
  void _resetScreen(){
    // these controller will occupied the ram space, so need clear them
    _weightCtrl.clear();
    _heightCtrl.clear();
    // for updating the UI in a stateful widget
    setState(() {
      _bmi = 0.0;
      _bmiOutput =  '';
      _bmiImage = 'assets/images/empty.png';
    });
  }

  //dispose
  // to overide the dispose method
  // Without dispose(), unused controllers stay in memory, causing leaks and performance issues
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _weightCtrl.dispose();
    _heightCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resize the screen, not allow them to scroll up n down(avoid overflow)
      // means everything must on one screen
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        // we no need to type these, just use the bulb icon()click the blue 'Column' to auto generate the wrapping section
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // insert stack widget for image and text
              Stack(
                // first layer:
                fit: StackFit.loose,
                alignment: AlignmentDirectional.center,
                children: [
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.orange,
                        width: 3,
                      ),
                        borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Image.asset(
                        _bmiImage
                    ),
                  ),

                  Container(
                    width: 150,
                    height: 150,
                    alignment: Alignment.center,
                    child: _bmi==0.0 ?
                    Text(
                      textAlign: TextAlign.center,
                      'Enter body weight and height to know your Body Mass Index (BMI)',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.orange
                      ),
                    ):Text(''),
                  )
                ],
              ),
              // insert text widget sow BMI result
              const Text("Your Body Mass Index (BMI) is :"),
              Text(
                _bmiOutput,
                style: Theme.of(context).textTheme.displaySmall,
              ),
              TextField(
                controller: _weightCtrl,
                // number only input type
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter weight (kg)',
                ),
              ),
              TextField(
                controller: _heightCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter height (meter)',
                ),
              ),
              // insert expanded widget to take up empty screen  space
              Expanded(child: SizedBox(height: double.infinity)),
              // Practical 4
              // insert information icon to link another page
              IconButton(
                  icon: Icon(Icons.info),
                  iconSize: 48,
                  color: Colors.orangeAccent,
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Info(bmi: _bmiOutput)));
                    }
              ),
              // insert reset and calculate button
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                      onPressed: _resetScreen, child: Text('Reset')),
                  ElevatedButton(
                      onPressed: _calculateBMI, child: Text('Calculate')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
