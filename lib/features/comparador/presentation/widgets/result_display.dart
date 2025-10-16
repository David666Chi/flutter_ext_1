import 'package:flutter/material.dart';

class ResultDisplay extends StatelessWidget {
  final int mayor;
  const ResultDisplay({super.key, required this.mayor});

  @override
  Widget build(BuildContext context) {
    return Text(
      'El mayor es: $mayor',
      style: Theme.of(context).textTheme.displayMedium,
    );
  }
}
