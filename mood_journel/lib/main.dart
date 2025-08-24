import 'package:flutter/material.dart';

import 'database_service.dart';
import 'mood_model.dart';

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
      home: const MyHomePage(title: 'Mood Record (SQLite)'),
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
  // declare instace of database service and local variables
  final dbService = DatabaseService();
  final descriptionController = TextEditingController();
  int _scale = 3;

  // show bottom sheet in main page
  void showBottomSheet(String functionTitle, Function()? onPressed) {
    showModalBottomSheet(
        context: context,
        elevation: 5,
        isScrollControlled: true,
        builder: (_) =>
            Container(
              padding: EdgeInsets.only(
                top: 15,
                left: 15,
                right: 15,
                bottom: MediaQuery
                    .of(context)
                    .viewInsets
                    .bottom + 120,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Select an emoji that represents your feeling'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        onPressed: () {
                          _scale = 1;
                        },
                        icon: Icon(Icons.sentiment_very_dissatisfied),
                        iconSize: 48,
                        color: Colors.red,
                      ),
                      IconButton(
                        onPressed: () {
                          _scale = 2;
                        },
                        icon: Icon(Icons.sentiment_dissatisfied),
                        iconSize: 48,
                        color: Colors.orange,
                      ),
                      IconButton(
                        onPressed: () {
                          _scale = 3;
                        },
                        icon: Icon(Icons.sentiment_neutral),
                        iconSize: 48,
                        color: Colors.blue,
                      ),

                      IconButton(
                        onPressed: () {
                          _scale = 4;
                        },
                        icon: Icon(Icons.sentiment_satisfied),
                        iconSize: 48,
                        color: Colors.purple,
                      ),
                      IconButton(
                        onPressed: () {
                          _scale = 5;
                        },
                        icon: Icon(Icons.sentiment_very_satisfied),
                        iconSize: 48,
                        color: Colors.green,
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  TextField(
                    controller: descriptionController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: 'Add a description',
                    ),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: onPressed, child: Text(functionTitle),
                  )

                ],
              ),
            ));
  }

  void addMood() {
    showBottomSheet('Add Mood', () async {
      var mood = MoodModel(
        id: 0,
        scale: _scale,
        description: descriptionController.text,
        createdOn: '',
      );

      dbService.insertMood(mood);
      // refresh and update the UI
      setState(() {});
      // clear input
      descriptionController.clear();
      // close bottom sheet
      Navigator.of(context).pop();
    });
  }

  void editMood(MoodModel mood) {
    descriptionController.text = mood.description;

    showBottomSheet('Update Mood', () async {
      var updatedMood = MoodModel(
        id: mood.id,
        scale: _scale,
        description: descriptionController.text,
        createdOn: mood.createdOn,
      );

      dbService.editMood(updatedMood);
      // refresh and update the UI
      setState(() {});
      // clear input
      descriptionController.clear();
      // close bottom sheet
      Navigator.of(context).pop();
    });
  }

  void deleteMood(int id) {
    dbService.deleteMood(id);
    // refresh and update the UI
    setState(() {});
    // clear input
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),

      body: FutureBuilder<List<MoodModel>>(


          future: dbService.getMood(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(),);
            }
            if (snapshot.hasData)
              // no record inside table
              if (snapshot.data!.isEmpty) {
                return Center(
                  child: Text('No record found'),
                );
              }

            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) =>
                  Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                        leading: emojiIcon(snapshot.data![index].scale),
                        title: Text(snapshot.data![index].description),
                        subtitle: Text(snapshot.data![index].createdOn),
                        trailing: SizedBox(
                          width: 100,
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),

                                onPressed: () =>

                                    editMood(snapshot.data![index]),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () =>
                                    deleteMood(snapshot.data![index].id),
                              ),
                            ],
                          ),
                        )),
                  ),
            );
          }),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => addMood(),
      ),
    );
  }


  Icon emojiIcon(int scale) {
    switch (scale) {
      case 1:
        return Icon(
          Icons.sentiment_very_dissatisfied,
          size: 48,
          color: Colors.red,
        );
      case 2:
        return Icon(
          Icons.sentiment_dissatisfied,
          size: 48,
          color: Colors.orange,
        );
      case 3:
        return Icon(
          Icons.sentiment_neutral,
          size: 48,
          color: Colors.blue,
        );
      case 4:
        return Icon(
          Icons.sentiment_satisfied,
          size: 48,
          color: Colors.deepPurpleAccent,
        );
      default:
        return Icon(
          Icons.sentiment_very_satisfied,
          size: 48,
          color: Colors.green,
        );
    }
  }

}
