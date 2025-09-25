import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item.dart';
import '../providers/item_provider.dart';

class AddEditItemScreen extends StatefulWidget {
  final Item? existing;
  AddEditItemScreen({this.existing});

  @override
  _AddEditItemScreenState createState() => _AddEditItemScreenState();
}

class _AddEditItemScreenState extends State<AddEditItemScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existing?.title ?? '');
    _descCtrl = TextEditingController(text: widget.existing?.description ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final provider = Provider.of<ItemProvider>(context, listen: false);

    final item = Item(
      id: widget.existing?.id,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      createdAt: widget.existing?.createdAt,
    );

    if (widget.existing == null) {
      await provider.addItem(item);
    } else {
      await provider.updateItem(item);
    }

    setState(() => _saving = false);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'تعديل عنصر' : 'إضافة عنصر')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(children: [
                TextFormField(
                  controller: _titleCtrl,
                  decoration: InputDecoration(labelText: 'العنوان'),
                  validator: (v) => (v==null || v.trim().isEmpty) ? 'اكتبي العنوان' : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _descCtrl,
                  decoration: InputDecoration(labelText: 'الوصف'),
                  maxLines: 4,
                  validator: (v) => (v==null || v.trim().isEmpty) ? 'اكتبي وصفاً' : null,
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _saving ? null : _save,
                    child: _saving ? CircularProgressIndicator(color: Colors.white) : Text(isEdit ? 'حفظ التعديل' : 'إضافة'),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
