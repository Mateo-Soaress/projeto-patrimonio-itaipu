import 'package:material_ui/material_ui.dart';
import 'package:sistema_patrimonios/views/home_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.lightGreenAccent),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: ColorScheme.fromSeed(
            seedColor: Colors.lightGreenAccent,
          ).surfaceTint,
        ),
        textTheme: TextTheme(
          titleLarge: TextStyle(
            color: Theme.of(context).colorScheme.onInverseSurface,
            fontSize: 25,
          ),
          titleMedium: TextStyle(fontSize: 30, fontWeight: FontWeight.normal),
          bodyMedium: TextStyle(fontSize: 20),
          labelSmall: TextStyle(
            fontSize: 15,
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
          labelMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.normal),
        ),
      ),
      home: HomePage(),
    );
  }
}
