import 'dart:developer';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';

import 'mood_model.dart';

class DatabaseService{
  static final DatabaseService _databaseService = DatabaseService._internal();
  factory DatabaseService() =>  _databaseService;
  DatabaseService._internal();
  static Database? _database;

  //get instance of the database
  Future<Database> get database async{
    if(_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // initialize the database
  Future<Database> _initDatabase() async{
    final getDirectory = await getApplicationDocumentsDirectory();
    String path = '${getDirectory.path}/moods.db';
    return await openDatabase(path, onCreate: _onCreate, version: 1);
  }

  //create the instance of database
  void _onCreate(Database db, int version) async{
    await db.execute('CREATE TABLE Moods('
        'id INTEGER PRIMARY KEY AUTOINCREMENT, '
        'scale INTEGER, '
        'description TEXT, '
        'createdOn DATETIME DEFAULT CURRENT_TIMESTAMP)');
    log('TABLE CREATED');
  }

  // retrieve details from database
  Future<List<MoodModel>> getMood() async{
    final db = await _databaseService.database;
    var data = await db.query('Moods');
    // select all moods from databse and generate a list
    List<MoodModel> moods = List.generate(data.length, (index) => MoodModel.fromJson(data[index]));
    print(moods.length);
    return moods;
  }

  // insert details to database
Future insertMood(MoodModel mood) async{
    final db = await _databaseService.database;
    // SQL of insert data to the table
    var data = await db.rawInsert('INSERT INTO Moods(scale, description) '
        'VALUES(?,?)',
        [mood.scale, mood.description]);
    log('inserted $data');
  }

  //edit details of the previous data
  Future editMood(MoodModel mood) async{
    final db = await _databaseService.database;
    // sql of edit data of the previous record
    var data = await db.update('Moods',  mood.toMap(), where:'id=?', whereArgs: [mood.id]);
    log('updated $data');
  }

  //delete details from the database
  Future deleteMood(int id) async {
    final db = await _databaseService.database;
    // sql of delete data of the previous record
    var data = await db.delete('Moods', where: 'id=?', whereArgs: [id]);
    log('deleted $data');
  }



}
