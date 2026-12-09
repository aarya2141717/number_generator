
import 'package:material_ui/material_ui.dart';
import 'pages/game_page.dart';

void main() {
  runApp(const NumberGeneratorApp());
}

class NumberGeneratorApp extends StatelessWidget {
  const NumberGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const GamePage(),
    );
  }
}
