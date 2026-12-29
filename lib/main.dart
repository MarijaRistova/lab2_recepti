import 'package:material_ui/material_ui.dart';

import 'screens/categories_screen.dart';
import 'screens/meals_screen.dart';
import 'screens/recipe_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
      ),
      home: const CategoriesScreen(),
      routes: {
        '/meals': (context) {
          final category = ModalRoute.of(context)!
              .settings.arguments as String;

          return MealsScreen(category: category);
        },

        '/recipe': (context) {
          final id = ModalRoute.of(context)!
              .settings.arguments as String?;

          return RecipeScreen(id: id);
        },
      },
    );
  }
}