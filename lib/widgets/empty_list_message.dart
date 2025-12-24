import 'package:flutter/material.dart';

class EmptyListMessage extends StatelessWidget {
  const EmptyListMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "لم تنفق شيئاً بعد ...",
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withAlpha(180),
          fontWeight: FontWeight.bold,
          wordSpacing: 1,
        ),
      ),
    );
  }
}
