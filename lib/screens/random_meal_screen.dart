import 'package:flutter/material.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  MealDetail? meal;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    meal = await ApiService.fetchRandomMeal();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Random Meal")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal!.thumbnail),
            const SizedBox(height: 12),
            Text(
              meal!.name,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(meal!.instructions),
          ],
        ),
      ),
    );
  }
}
