import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:path/path.dart';
class NoteDatabase{
  static final NoteDatabase instance= NoteDatabase._init();
                    NoteDatabase._init();
  static sqflite.Database? _database;

Future<sqflite.Database> get database async{
    if(_database!=null) return _database!;
    _database= await _initDB('notes.db');
    return _database!;
  }


  Future<sqflite.Database>_initDB(String filepath)async{
    final dbpath= await sqflite.getDatabasesPath();
    final path = join(dbpath,filepath);
    return await sqflite.openDatabase(path,
    version:1,
    onCreate:_createDB,
    );
  }
    Future _createDB(sqflite.Database db, int version)async{
      await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        date TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        color INTEGER NOT NULL Default 0
      )''');
    }
  Future<int>addNote(
    String title,
    String description,
    String date,
    String createdAt,
    String updatedAt,
    int colorIndex
  )async{
  final db= await instance.database;
  return await db.insert('notes',{
    'title':title,
    'description':description,
    'date':date,
    'createdAt':createdAt,
    'updatedAt':updatedAt,
    'color':colorIndex
  });}
  
  Future<List<Map<String,dynamic>>> getNotes()async{
    final db= await instance.database;
    final result= await db.query('notes', orderBy: 'date DESC');
    return result;
  }

  Future<int>updateNote(
    int id,
    String title,
    String description,
    String date,
    String updatedAt,
    int colorIndex
  )async{
    final db= await instance.database;
    return await db.update('notes',{
      'title':title,
      'description':description,
      'date':date,
      'updatedAt':updatedAt,
      'color':colorIndex,

    },where: 'id=?', whereArgs: [id]);  }


    Future<int>deleteNote(int id) async{
      final db=await instance.database;
      return await db.delete('notes', where: 'id=?', whereArgs: [id]);  
    }

    Future<void> savenote(// this function will decide whether to add a new note or update an existing one
      {int? id,
      required String title,
      required String description,
      required String date,
      required String createdAt,
      required String updatedAt,
      required int color,
      })async{
        if(id==null){
          await addNote(title, description, date, createdAt, updatedAt, color);
        }else{
          await updateNote(id, title, description, date, updatedAt, color);
        }
      }

      

}