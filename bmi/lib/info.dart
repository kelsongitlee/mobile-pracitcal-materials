import 'package:flutter/material.dart';

class Info extends StatelessWidget {
  // declare local variable to accept value
  final String bmi;
  const Info({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    // replace scaffold
    return Scaffold(
      appBar: AppBar(
        title: const Text('Body Mass Index Info'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // a. Text description
            const Text(
              'Body mass index (BMI) is a value derived from the mass (weight) and height of a person.\n\nThe BMI is defined as the body mass divided by the square of the body height, and is expressed in units of kg/m\u00B2, resulting from mass in kilograms (kg) and height in metres (m).',
            ),

            // b. Table for BMI value and classification
            Table(
              border: TableBorder.all(color: Colors.orangeAccent),
              children: const [
                TableRow(
                  children: [
                    TableCell(
                      child: Text(
                        'BMI Value',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    TableCell(
                      child: Text(
                        'Classification',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Center(
                        child: Text(
                          'Below 18.5',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Center(
                        child: Text(
                          'Underweight',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
                // TODO: Continue inserting the remaining two rows.
                TableRow(
                  children: [
                    TableCell(
                      child: Center(
                        child: Text(
                          '18.5 - 24.9',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Center(
                        child: Text(
                          'Normal',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    TableCell(
                      child: Center(
                        child: Text(
                          '25.0 and above',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    TableCell(
                      child: Center(
                        child: Text(
                          'Overweight',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // c. Text showing BMI result from previous screen
            bmi == ''
                ? Text('\nPlease enter your weight and height.')
                : Text('\nYou Body Mass Index (BMI) is : $bmi'),

            // d. Expanded widget
            Expanded(child: SizedBox()),

            // e. ElevatedButton to go back
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Go back!'),
            ),
          ],
        ),
      ),
    );
  }
}
