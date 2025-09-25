import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'repositories/item_repository.dart';
import 'providers/item_provider.dart';
import 'screen/login_screen.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- هنا نستخدم الصنف الملموس (concrete implementation) وليس الواجهة abstract ---
  final repository = DbItemRepository();
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final dynamic repository;
  const MyApp({Key? key, required this.repository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ItemProvider(repository: repository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CRUD OOP App',
        theme: AppTheme.lightTheme,
        home: LoginScreen(),
      ),
    );
  }
}
