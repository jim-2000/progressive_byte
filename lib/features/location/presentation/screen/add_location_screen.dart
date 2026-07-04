import 'package:flutter/material.dart';
import 'package:progressive_byte/features/location/presentation/widgets/location_form.dart';

class AddLocationScreen extends StatelessWidget {
  const AddLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New location'),
        leading: const BackButton(),
      ),
      body: LocationForm(
        onSave: (entity) async {
          Navigator.of(context).pop(entity);
        },
      ),
    );
  }
}
