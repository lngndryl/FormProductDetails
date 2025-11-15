import 'package:flutter/material.dart';

class ResultDialog extends StatelessWidget {
  final Map<String, String> data;

  const ResultDialog({
    Key? key,
    required this.data,
  }) : super(key: key);

  static void show(BuildContext context, Map<String, String> data) {
    showDialog(
      context: context,
      builder: (BuildContext context) => ResultDialog(data: data),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Form Submitted Successfully'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Text('${entry.key}: ${entry.value}'),
          );
        }).toList(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
