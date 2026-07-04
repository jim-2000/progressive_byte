import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/components/app_bar.dart';
import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_bloc.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_event.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_state.dart';
import 'package:progressive_byte/features/location/presentation/screen/add_location_screen.dart';
import 'package:progressive_byte/features/location/presentation/screen/edit_location_screen.dart';
import 'package:progressive_byte/features/location/presentation/widgets/location_card.dart';
import 'package:progressive_byte/features/location/presentation/widgets/location_search_bar.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<LocationBloc>().add(LocationStarted());
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openAdd() async {
    final entity = await Navigator.push<LocationEntity>(
      context,
      MaterialPageRoute(builder: (_) => const AddLocationScreen()),
    );
    if (entity != null && mounted) {
      context.read<LocationBloc>().add(LocationAddRequested(entity));
    }
  }

  Future<void> _openEdit(LocationEntity location) async {
    final entity = await Navigator.push<LocationEntity>(
      context,
      MaterialPageRoute(builder: (_) => EditLocationScreen(location: location)),
    );
    if (entity != null && mounted) {
      context.read<LocationBloc>().add(LocationUpdateRequested(entity));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Locations',
        action: _AddActionButton(onTap: _openAdd),
      ),
      body: BlocConsumer<LocationBloc, LocationState>(
        listener: (context, state) {
          if (state is LocationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red.shade700,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is LocationLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is LocationLoaded) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md, AppSpacing.md, AppSpacing.md, 0),
                  child: LocationSearchBar(
                    controller: _searchCtrl,
                    onChanged: (v) =>
                        context.read<LocationBloc>().add(LocationSearchChanged(v)),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async =>
                        context.read<LocationBloc>().add(LocationRefreshRequested()),
                    child: state.filtered.isEmpty
                        ? const _EmptyState()
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(
                                AppSpacing.md, 0, AppSpacing.md, AppSpacing.xl),
                            itemCount: state.filtered.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (_, i) {
                              final loc = state.filtered[i];
                              return Dismissible(
                                key: ValueKey(loc.id),
                                direction: DismissDirection.endToStart,
                                background: _DeleteBackground(),
                                onDismissed: (_) => context
                                    .read<LocationBloc>()
                                    .add(LocationDeleteRequested(loc.id)),
                                child: LocationCard(
                                  location: loc,
                                  onTap: () => _openEdit(loc),
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            );
          }
          if (state is LocationError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpacing.md),
                  TextButton(
                    onPressed: () =>
                        context.read<LocationBloc>().add(LocationStarted()),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

class _DeleteBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.red.shade600,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: const Icon(Icons.delete_outline_rounded, color: Colors.white, size: 24),
    );
  }
}

class _AddActionButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AddActionButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: BrandColors.primary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_off_outlined,
              size: 48,
              color: Theme.of(context).brightness == Brightness.light
                  ? LightColors.grey
                  : DarkColors.grey),
          const SizedBox(height: AppSpacing.md),
          Text('No locations found',
              style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
