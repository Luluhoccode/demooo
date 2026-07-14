import 'package:path/path.dart';

import 'package:sqflite/sqflite.dart';

class DatabaseHelper{

  DatabaseHelper._();

  static final DatabaseHelper instance=DatabaseHelper._();

  Database? _database;

  Future<Database> get database async{

    _database ??= await initDatabase();

    return _database!;

  }

  Future<Database> initDatabase() async{

    final path=join(

      await getDatabasesPath(),

      "users.db",

    );

    return await openDatabase(

      path,

      version:1,

      onCreate:(db,version) async{

        await db.execute("""

        CREATE TABLE users(

        id INTEGER PRIMARY KEY AUTOINCREMENT,

        fullName TEXT,

        email TEXT,

        avatar TEXT

        )

        """);

      },

    );

  }

}