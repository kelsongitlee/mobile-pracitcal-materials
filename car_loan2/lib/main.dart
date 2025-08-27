import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// put intl cuz next time can directly use it
import 'package:intl/intl.dart' as intl;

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Car Loan Calculator'),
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
  // declare variable

  double _loanAmount = 0.0;
  double _netIncome = 0.0;
  double _interestRate = 0.0;
  int _loanPeriod = 1;
  bool _hasGuarantor = false;
  int _carType = 1;
  double _repaymentAmount = 0.0;
  String _repaymentOutput = '';
  final _years = [1, 2, 3, 4, 5, 6, 7, 8, 9];

  // declare controller
  final loanAmountCtrl = TextEditingController();
  final netIncomeCtrl = TextEditingController();
  final interestRateCtrl = TextEditingController();

  // set focus to specific widget
  final _myFocusNode = FocusNode();

  // format output with Malaysia currency (MYR)
  // force 3 digit after decimal point(xxx.00), if 4 digit add coma(x,xxx.00)
  final myCurrency = intl.NumberFormat('#,##0.00', 'ms_MY');

  // declare form controller - manages the form state
  // Used for validations and also for saving the form
  final _formKey = GlobalKey<FormState>();

  // prompt the simple alert
  void myAlertDialog() {
    AlertDialog eligibilityAlertDialog = AlertDialog(
      title: Text('Eligibility'),
      content: Text(
        'You are not eligible for this loan. '
            'Get a guarantor to proceed',
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Ok'),
        ),
      ],
    );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return eligibilityAlertDialog;
      },
    );
  }

  // calculate the repayment amount
  void _calculateRepayment() {
    // convert data type from string to double
    _loanAmount = double.parse(loanAmountCtrl.text);
    _netIncome = double.parse(netIncomeCtrl.text);
    _interestRate = double.parse(interestRateCtrl.text);

    // formula for interest
    var interest = _loanAmount * _interestRate / 100 * _loanPeriod;
    // repayment formula
    _repaymentAmount = (_loanAmount + interest) / (_loanPeriod * 12);

    bool eligible = _netIncome * 0.3 >= _repaymentAmount;

    if (eligible || _hasGuarantor) {
      setState(() {
        _repaymentOutput =
        "Repayment Amount: ${myCurrency.currencySymbol}"
            "${myCurrency.format(_repaymentAmount)}"
        'Eligibility: ${eligible ? 'Eligible' : 'Not Eligible'}\n'
            '(With a guarantor : ${_hasGuarantor ? 'Yes' : 'No'})';
      });
    } else {
      myAlertDialog();

      // clear repayment output
      setState(() {
        _repaymentOutput = '';
      });
    }
  }

  // validate interest rate
  bool validInterest(int carType){
    double rate = double.parse(interestRateCtrl.text);

    if(carType == 1){
      // new car interest rate
      return rate >= 2.5 && rate <= 3.2;
    }else{
      // used car interest rate
      return rate >= 3.2 && rate <= 4.45;
    }
  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    loanAmountCtrl.dispose();
    netIncomeCtrl.dispose();
    interestRateCtrl.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Form(
        // key is important for form validation, else we cannot do validation
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              decoration: InputDecoration(labelText: 'Loan Amount'),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              controller: loanAmountCtrl,
              focusNode: _myFocusNode,
              validator: (value){
                if (value == null || value.isEmpty){
                  return 'Please enter loan amount';
                }
                return null;
              },
            ),
            TextFormField(
              decoration: InputDecoration(labelText: 'Net Income'),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              controller: netIncomeCtrl,
              validator: (value){
                if (value == null || value.isEmpty){
                  return 'Please enter net income';
                }
                return null;
              },
            ),

            const SizedBox(height: 10), // <-- ADD THIS

            DropdownButtonFormField(
              value: _loanPeriod,
              items: _years.map((int item){
                return DropdownMenuItem(
                    value: item,
                    child: Text('$item year(s)')
                );
              }).toList(),
              onChanged: (int? item){
                setState(() {
                  _loanPeriod = item!;
                });
              },
              validator: (value){
                if (value == 0){
                  return 'Please select an option';
                }
                return null;
              },
              decoration: InputDecoration(
                  labelText: 'Select Loan Period (years)'
              ),
            ),


            TextFormField(
              decoration: InputDecoration(labelText: 'Interest Rate (%)'),
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
                // signed(true) allow negative number,
                signed: false,
              ),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
              controller: interestRateCtrl,
              validator: (value){
                if (value == null || value.isEmpty){
                  return 'Please enter interest rate';
                }
                return null;
              },
            ),

            CheckboxListTile(
              value: _hasGuarantor,
              title: Text('I have a guarantor'),
              onChanged: (value) {
                setState(() {
                  _hasGuarantor = value!;
                });
              },
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Text('Car Type',
              textDirection: TextDirection.ltr,),
            ),
            RadioListTile(
                title: const Text('New'),
                value: 1, //New car
                groupValue: _carType,
                onChanged: (value){
                  setState(() {
                    _carType = value!;
                  });
                }),
            RadioListTile(
                title: const Text('Used'),
                value: 2, //Used car
                groupValue: _carType,
                onChanged: (value){
                  setState(() {
                    _carType = value!;
                  });
                }),
            Text(_repaymentOutput),

            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()){
                  if(validInterest(_carType)){
                    _calculateRepayment();
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Invalid interest rate'),

                      ),
                    );
                  }
                }
              },
              child: Text('Calculate'),
            ),

          ],
        ),
      ),
    );
  }
}
