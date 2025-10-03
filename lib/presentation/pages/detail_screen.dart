import 'package:flutter/material.dart';
import '../widgets/molecules/ingredient_list_widget.dart';
import '../widgets/molecules/recipe_widget.dart';

class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({Key? key}) : super(key: key);

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {

  final List<Map<String, dynamic>> _ingredients = [
    {'text': '2 tazas de harina', 'checked': false},
    {'text': '1 taza de azúcar', 'checked': false},
    {'text': '2 huevos', 'checked': true}, // Un ejemplo ya marcado
    {'text': '100g de mantequilla', 'checked': false},
    {'text': '1 cucharadita de extracto de vainilla', 'checked': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pastel de Vainilla'),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Información de Preparación',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  RecipeStatWidget(
                    icon: Icons.timer,
                    label: 'Preparación',
                    value: '15 min',
                  ),
                  RecipeStatWidget(
                    icon: Icons.whatshot,
                    label: 'Cocción',
                    value: '30 min',
                  ),
                  RecipeStatWidget(
                    icon: Icons.pie_chart,
                    label: 'Porciones',
                    value: '8',
                  ),
                ],
              ),
              const Divider(height: 40, thickness: 1),


              const Text(
                'Ingredientes',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              Column(
                children: List.generate(_ingredients.length, (index) {
                  final ingredient = _ingredients[index];
                  return IngredientListItemWidget(
                    ingredientText: ingredient['text'],
                    isChecked: ingredient['checked'],
                    onToggle: (bool? value) {
                      setState(() {
                        _ingredients[index]['checked'] = value ?? false;
                      });
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}