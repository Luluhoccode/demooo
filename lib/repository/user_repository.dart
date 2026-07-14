import '../database/database_helper.dart';

import '../models/user.dart';

class UserRepository{

  final db=DatabaseHelper.instance;

  Future<List<User>> getUsers() async{

    final database=await db.database;

    final result=await database.query("users");

    return result.map((e)=>User.fromMap(e)).toList();

  }

  Future<void> addUser(User user) async{

    final database=await db.database;

    await database.insert(

      "users",

      user.toMap(),

    );

  }

  Future<void> updateUser(User user) async{

    final database=await db.database;

    await database.update(

      "users",

      user.toMap(),

      where:"id=?",

      whereArgs:[user.id],

    );

  }

  Future<void> deleteUser(int id) async{

    final database=await db.database;

    await database.delete(

      "users",

      where:"id=?",

      whereArgs:[id],

    );

  }

}