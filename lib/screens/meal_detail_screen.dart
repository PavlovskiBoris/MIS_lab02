import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';

class MealDetailScreen extends StatefulWidget {
  final String id;

  const MealDetailScreen({super.key, required this.id});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  MealDetail? meal;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    meal = await ApiService.fetchMealDetail(widget.id);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipe Detail")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal!.thumbnail),

            const SizedBox(height: 12),
            Text(meal!.name,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold)),

            const SizedBox(height: 12),
            const Text("Ingredients",
                style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ...meal!.ingredients.map((e) => Text("• $e")),

            const SizedBox(height: 20),
            const Text("Instructions",
                style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(meal!.instructions),

            const SizedBox(height: 20),
            if (meal!.youtube != null &&
                meal!.youtube!.isNotEmpty)
              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text("Watch on YouTube"),
                onPressed: () {
                  launchUrl(Uri.parse(meal!.youtube!),
                      mode: LaunchMode.externalApplication);
                },
              ),
          ],
        ),
      ),
    );
  }
}
