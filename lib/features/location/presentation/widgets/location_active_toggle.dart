import 'package:flutter/material.dart';

class LocationActiveToggle extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const LocationActiveToggle({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Active', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(
                'Workers can check in here',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Switch(value: isActive, onChanged: onChanged),
      ],
    );
  }
}
