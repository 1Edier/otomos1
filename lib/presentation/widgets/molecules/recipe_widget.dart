import 'package:flutter/material.dart';

class RecipeStatWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const RecipeStatWidget({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [
        Icon(icon),
         const SizedBox(width: 8),
        Text('$label: $value'),
      ],
    );
  }
}