import 'dart:async';
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_card.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({
    super.key,
    required this.category,
  });

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final MealService service = MealService();

  late Future<List<Meal>> meals;

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    meals = service.getMeals(widget.category);
  }

  void searchMeals(String query) {
    _debounce?.cancel();

    _debounce = Timer(
      const Duration(milliseconds: 350),
      () {
        setState(() {
          meals = service.searchMeals(
            widget.category,
            query,
          );
        });
      },
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search meals...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onChanged: searchMeals,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return const Center(
                    child: Text('Failed to load meals.'),
                  );
                }

                final mealList = snapshot.data ?? <Meal>[];

                if (mealList.isEmpty) {
                  return const Center(
                    child: Text('No meals found.'),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 250,
                    mainAxisExtent: 240,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: mealList.length,
                  itemBuilder: (context, index) {
                    final meal = mealList[index];

                    return MealCard(
                      meal: meal,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/recipe',
                          arguments: meal.id,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
