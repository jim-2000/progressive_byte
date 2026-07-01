import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:progressive_byte/components/app_bar.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Location'),
      body: const Center(
        child: Text('Location Screen'),
      ),
    );
  }
}
