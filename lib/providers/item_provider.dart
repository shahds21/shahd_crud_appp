import 'package:flutter/material.dart';
import '../models/item.dart';
import '../repositories/item_repository.dart';

class ItemProvider extends ChangeNotifier {
  final ItemRepository repository;
  List<Item> _items = [];
  bool loading = false;

  ItemProvider({required this.repository}) {
    loadItems();
  }

  List<Item> get items => _items;

  Future<void> loadItems() async {
    loading = true;
    notifyListeners();
    _items = await repository.getItems();
    loading = false;
    notifyListeners();
  }

  Future<void> addItem(Item item) async {
    await repository.insertItem(item);
    await loadItems();
  }

  Future<void> updateItem(Item item) async {
    await repository.updateItem(item);
    await loadItems();
  }

  Future<void> deleteItem(int id) async {
    await repository.deleteItem(id);
    await loadItems();
  }
}
