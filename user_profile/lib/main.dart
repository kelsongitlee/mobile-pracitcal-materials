import 'package:flutter/material.dart';

// import references and package
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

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
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'User Profile (Shared Preference)'),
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

  // declare controller
  final _nameTextEditingCOntroller = TextEditingController();
  final _emailTextEditingController = TextEditingController();


  // load profile to shw user details (name and email)
  Future _loadProfile() async{
    final prefs = await SharedPreferences.getInstance();
    _nameTextEditingCOntroller.text = prefs.getString('name') ?? "";
    _emailTextEditingController.text = prefs.getString('email') ?? "";
  }

  // update profile to save user details (name and email)
  Future _updateProfile() async{
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('name', _nameTextEditingCOntroller.text);
    prefs.setString('email', _emailTextEditingController.text);
  }

  // call loadProfile function through overiding the initState function

  @override
  void initState() {
    // TODO: implement initState
    _loadProfile();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose

    super.dispose();
    _nameTextEditingCOntroller.dispose();
    _emailTextEditingController.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _nameTextEditingCOntroller,
              keyboardType: TextInputType.name,
              decoration: const InputDecoration(
                labelText: 'Name',
              ),
            ),

            TextField(
              controller: _emailTextEditingController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
              ),
            ),

            Expanded(child: SizedBox()),

            ElevatedButton(onPressed: (){
              _updateProfile();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Profile Info Saved.'))
              );
            }, child: Text('Save')
            ),

          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
