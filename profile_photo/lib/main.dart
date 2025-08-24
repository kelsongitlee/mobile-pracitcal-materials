import 'dart:io';

import 'package:flutter/material.dart';

// import packages
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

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
      home: const MyHomePage(title: 'Profile Photo Data File'),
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

  File? _image;
  final picker = ImagePicker();

  // obtain image from gallery
  Future getImageFromGallery() async{
    final pickerFile = await picker.pickImage(source: ImageSource.gallery);

    if(pickerFile != null){
      setState(() {
        _image = File(pickerFile.path);
      });
    }
  }

  // save image into thee app folder (specific location)
  Future savePicture() async{
    if(_image != null){
      try{
        final appDocDir = await getApplicationDocumentsDirectory();
        final newImagePath = '${appDocDir.path}/profile.png';
        await _image!.copy(newImagePath);
        print('File image copied successfully to $newImagePath');
      }catch (e){
        print('File image copy failed: $e');
      }
    }else{
      AlertDialog(
        title: Text('Profile Image'),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text('Profile Image'),
              Text('Profile Image FIle Is Missing'),
            ],
          ),
        ),
      );
    }
  }

  // load image from the app folder
  Future loadProfileImage() async{
    final appDocDir = await getApplicationDocumentsDirectory();
    final imagePath = '${appDocDir.path}/profile.png';

    // create the destination file path

    final file = File(imagePath);

    if(await file.exists()){
      setState(() {
        _image = file;
        print('File path: $imagePath');
      });
    }else{
      print('File not found in $imagePath');
    }
  }

  //call loadProfileImage function through overriding initiate function
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadProfileImage();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _image == null ? Image.asset(
              'assets/images/profile.png',
              width: 150,
              height: 150,
            ) : Image.file(
              _image!,
              width: 150,
              height: 150,
            ),

            SizedBox(height: 8.0),

            IconButton(
              onPressed: (){
            getImageFromGallery();
            },
                icon: Icon(Icons.edit),
              color: Colors.grey,
            ),

            SizedBox(height: 8.0,),

            ElevatedButton(onPressed: (){
              savePicture();
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Profile image saved'))
              );
            },
                child: Text('Save'),
            ),

          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
