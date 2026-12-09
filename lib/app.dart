import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/number_generator_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:NumberGeneratorPage(),
      
    );
  }
}