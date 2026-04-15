import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';

// Tela de detalhes da refeição
class MealDetailScreen extends StatelessWidget {
  
  final Function(Meal) onToggleFavorite;
  final bool Function(Meal) isfavorite;

  const MealDetailScreen(
    this.onToggleFavorite,
    this.isfavorite, {
    super.key,
  });

  // Título das seções
  _createSectionTile(BuildContext context, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  // Caixa das seções
  Widget _createSectionContainer(Widget child) {
    return Container(
      width: 300,
      height: 250,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {

    // Recebe refeição enviada pela rota
    final meal =
        ModalRoute.of(context)!.settings.arguments as Meal;

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        backgroundColor:
            Theme.of(context).colorScheme.primary,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[

            // Imagem
            Container(
              height: 300,
              width: double.infinity,
              child: Image.network(
                meal.imageUrl,
                fit: BoxFit.cover,
              ),
            ),

            // Ingredientes
            _createSectionTile(context, 'Ingredientes'),

            _createSectionContainer(
              ListView.builder(
                itemCount: meal.ingredients.length,
                itemBuilder: (ctx, index) {
                  return Card(
                    color: Theme.of(context)
                        .colorScheme
                        .secondary,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 10,
                      ),
                      child: Text(
                        meal.ingredients[index],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Passos
            _createSectionTile(context, 'Passos'),

            _createSectionContainer(
              ListView.builder(
                itemCount: meal.steps.length,
                itemBuilder: (ctx, index) {
                  return Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            '${index + 1}',
                          ),
                        ),
                        title: Text(
                          meal.steps[index],
                        ),
                      ),
                      Divider(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Botão favorito
      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            Theme.of(context)
                .colorScheme
                .secondary,

        child: Icon(
          isfavorite(meal)
              ? Icons.star
              : Icons.star_border,
        ),

        onPressed: () {
          onToggleFavorite(meal);
        },
      ),
    );
  }
}