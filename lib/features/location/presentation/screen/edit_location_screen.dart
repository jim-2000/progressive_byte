import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_bloc.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_event.dart';
import 'package:progressive_byte/features/location/presentation/widgets/location_form.dart';

class EditLocationScreen extends StatelessWidget {
  final LocationEntity location;
  const EditLocationScreen({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit location'),
        leading: const BackButton(),
      ),
      body: LocationForm(
        initial: location,
        onSave: (entity) async => Navigator.of(context).pop(entity),
        onDelete: () async {
          context.read<LocationBloc>().add(LocationDeleteRequested(location.id));
          if (context.mounted) Navigator.of(context).pop();
        },
      ),
    );
  }
}
