import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/item_provider.dart';
import '../models/item.dart';
import 'add_edit_item_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ItemProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('قائمة العناصر'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => Navigator.of(context).pushReplacementNamed('/'), // ترجع الشاشة الافتراضية (Login)
          )
        ],
      ),
      body: provider.loading
          ? Center(child: CircularProgressIndicator())
          : provider.items.isEmpty
          ? Center(child: Text('لا توجد عناصر. أضفي أول عنصر الآن!'))
          : ListView.builder(
        itemCount: provider.items.length,
        itemBuilder: (ctx, i) {
          final item = provider.items[i];
          return Dismissible(
            key: ValueKey(item.id),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Icon(Icons.delete_forever, color: Colors.white),
            ),
            confirmDismiss: (_) async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (c) => AlertDialog(
                  title: Text('تأكيد الحذف'),
                  content: Text('هل تريد حذف "${item.title}"؟'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(c, false), child: Text('إلغاء')),
                    TextButton(onPressed: () => Navigator.pop(c, true), child: Text('حذف')),
                  ],
                ),
              );
              return ok ?? false;
            },
            onDismissed: (_) async {
              await provider.deleteItem(item.id!);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم الحذف')));
            },
            child: ListTile(
              title: Text(item.title),
              subtitle: Text(item.description),
              trailing: IconButton(
                icon: Icon(Icons.edit),
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddEditItemScreen(existing: item))),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddEditItemScreen())),
      ),
    );
  }
}
