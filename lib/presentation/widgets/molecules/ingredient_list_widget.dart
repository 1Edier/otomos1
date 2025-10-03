import 'package:flutter/material.dart';

class IngredientListItemWidget extends StatelessWidget {
  final String ingredientText;
  final bool isChecked;
  final ValueChanged<bool?> onToggle;

  const IngredientListItemWidget({
    Key? key,
    required this.ingredientText,
    required this.isChecked,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: isChecked,
          onChanged: onToggle,
        ),
         Expanded(
          child: Text(
            ingredientText,
            style: TextStyle(
              decoration: isChecked ? TextDecoration.lineThrough : TextDecoration.none,
            ),
          ),
        ),
      ],
    );
  }
}