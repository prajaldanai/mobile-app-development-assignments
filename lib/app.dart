import 'package:classwork3/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const DashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
