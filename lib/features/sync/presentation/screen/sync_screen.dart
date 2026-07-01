import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:progressive_byte/components/app_bar.dart';

class SyncScreen extends StatelessWidget {
  const SyncScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Sync'),
      body: const Center(
        child: Text('Sync Screen'),
      ),
    );
  }
}
