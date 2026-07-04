import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:progressive_byte/components/app_button.dart';
import 'package:progressive_byte/components/app_outlined_button.dart';
import 'package:progressive_byte/components/app_text_field.dart';
import 'package:progressive_byte/core/di/service_locator.dart';
import 'package:progressive_byte/core/services/geo_location_service.dart';
import 'package:progressive_byte/core/utils/validators.dart';
import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/presentation/widgets/location_active_toggle.dart';
import 'package:progressive_byte/features/location/presentation/widgets/location_radius_slider.dart';
import 'package:progressive_byte/features/location/presentation/widgets/map_preview.dart';
import 'package:progressive_byte/features/location/presentation/widgets/use_current_location_button.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class LocationForm extends StatefulWidget {
  final LocationEntity? initial;
  final Future<void> Function(LocationEntity) onSave;
  final Future<void> Function()? onDelete;

  const LocationForm({
    super.key,
    this.initial,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<LocationForm> createState() => _LocationFormState();
}

class _LocationFormState extends State<LocationForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _latCtrl;
  late final TextEditingController _lngCtrl;
  late double _radius;
  late bool _isActive;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final loc = widget.initial;
    _nameCtrl = TextEditingController(text: loc?.name ?? '');
    _latCtrl = TextEditingController(text: loc != null ? loc.latitude.toStringAsFixed(6) : '');
    _lngCtrl = TextEditingController(text: loc != null ? loc.longitude.toStringAsFixed(6) : '');
    _radius = (loc?.radiusMeters ?? 150).toDouble();
    _isActive = loc?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    try {
      await widget.onSave(LocationEntity(
        id: widget.initial?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameCtrl.text.trim(),
        latitude: double.parse(_latCtrl.text.trim()),
        longitude: double.parse(_lngCtrl.text.trim()),
        radiusMeters: _radius.round(),
        isActive: _isActive,
      ));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete location'),
        content: const Text('This location will be permanently removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) await widget.onDelete!();
  }

  void _onLocationFetched(double lat, double lng, String name) {
    _latCtrl.text = lat.toStringAsFixed(6);
    _lngCtrl.text = lng.toStringAsFixed(6);
    if (name.isNotEmpty) _nameCtrl.text = name;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const MapPreview(),
            const SizedBox(height: AppSpacing.md),
            UseCurrentLocationButton(
              geoLocationService: getIt<LocationService>(),
              onResult: _onLocationFetched,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              label: 'Location name',
              hint: 'Downtown Branch',
              controller: _nameCtrl,
              textInputAction: TextInputAction.next,
              validator: Validators.required,
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppTextField(
                    label: 'Latitude',
                    hint: '25.2048',
                    controller: _latCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*')),
                    ],
                    textInputAction: TextInputAction.next,
                    validator: Validators.latitude,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AppTextField(
                    label: 'Longitude',
                    hint: '55.2708',
                    controller: _lngCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*')),
                    ],
                    textInputAction: TextInputAction.done,
                    validator: Validators.longitude,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Geofence radius',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                ),
                Text(
                  '${_radius.round()} m',
                  style: const TextStyle(color: BrandColors.primary, fontWeight: FontWeight.w700, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            LocationRadiusSlider(
              value: _radius,
              onChanged: (v) => setState(() => _radius = v),
            ),
            const SizedBox(height: AppSpacing.md),
            LocationActiveToggle(
              isActive: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Save location',
              onPressed: _submit,
              isLoading: _isSaving,
            ),
            if (widget.onDelete != null) ...[
              const SizedBox(height: AppSpacing.md),
              AppOutlinedButton(
                label: 'Delete location',
                icon: Icons.delete_outline_rounded,
                color: Theme.of(context).colorScheme.error,
                onPressed: _confirmDelete,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
