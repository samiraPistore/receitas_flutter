import 'package:flutter/material.dart';
import 'package:meals/components/meal_item.dart';
import 'package:meals/models/meal.dart';
import '../models/category.dart';

// Tela que mostra refeições da categoria escolhida
class CategoriesMealsScreen extends StatelessWidget {
  
  final List<Meal> meals;

  const CategoriesMealsScreen(
    this.meals, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    // Recebe categoria enviada pela rota
    final category =
        ModalRoute.of(context)!.settings.arguments
            as Category;

    // Filtra refeições da categoria
    final categoryMeals = meals.where((meal) {
      return meal.categories.contains(category.id);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: categoryMeals.length,
        itemBuilder: (ctx, index) {
          return MealItem(categoryMeals[index]);
        },
      ),
    );
  }
}