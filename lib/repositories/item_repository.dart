import '../models/item.dart';
import '../services/database_helper.dart';
import 'package:sqflite/sqflite.dart';

abstract class ItemRepository {
  Future<int> insertItem(Item item);
  Future<List<Item>> getItems();
  Future<int> updateItem(Item item);
  Future<int> deleteItem(int id);
}

class DbItemRepository implements ItemRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  @override
  Future<int> insertItem(Item item) async {
    final db = await _dbHelper.database;
    return await db.insert('items', item.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<List<Item>> getItems() async {
    final db = await _dbHelper.database;
    final maps = await db.query('items', orderBy: 'createdAt DESC');
    return maps.map((m) => Item.fromMap(m)).toList();
  }

  @override
  Future<int> updateItem(Item item) async {
    final db = await _dbHelper.database;
    return await db.update('items', item.toMap(), where: 'id = ?', whereArgs: [item.id]);
  }

  @override
  Future<int> deleteItem(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }
}
