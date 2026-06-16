import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Api_app.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';

class ApiProvider extends StatelessWidget {
  const ApiProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => GridStyleLogic()),
      ChangeNotifierProvider(create: (_) => DarkLogic()),
    ],
      child: const ApiApp(),
    );
  }
}
