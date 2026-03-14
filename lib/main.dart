import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasa_cafe/config/themes/theme_app.dart';
import 'package:tasa_cafe/presentation/provider/tasa_provider.dart';
import 'package:tasa_cafe/presentation/screens/cafe/cafe_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (context) => TasaProvider()..loadTasas(),
        ),
      ],
      child: MaterialApp(
        theme: Themeapp().theme(),
        debugShowCheckedModeBanner: false,
        title: 'TasaCase',
        home: CafeScreen(),
      ),
    );
  }
}
