import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:evently_app_abbas/core/widgets/custom_elevted_button.dart';
import 'package:evently_app_abbas/features/maps/domain/entities/location_entity.dart';
import 'package:evently_app_abbas/features/maps/presentation/cubit/location_picker_cubit.dart';
import 'package:evently_app_abbas/features/maps/presentation/cubit/location_picker_state.dart';
import 'package:evently_app_abbas/features/maps/presentation/widgets/osm_tile_layer.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PickLocationScreen extends StatefulWidget {
  const PickLocationScreen({super.key});

  @override
  State<PickLocationScreen> createState() => _PickLocationScreenState();
}

class _PickLocationScreenState extends State<PickLocationScreen> {
  static const LatLng _defaultCenter = LatLng(30.0444, 31.2357);
  final MapController _mapController = MapController();
  bool _didInit = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInit) {
      final initialLocation =
          ModalRoute.of(context)?.settings.arguments as LocationEntity?;
      context.read<LocationPickerCubit>().setInitialLocation(initialLocation);
      _didInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.chooseEventLocation),
      ),
      body: BlocConsumer<LocationPickerCubit, LocationPickerState>(
        listenWhen: (previous, current) =>
            previous.errorId != current.errorId ||
            previous.selectedLocation != current.selectedLocation,
        listener: (context, state) {
          if (state.errorMessage != null) {
            ToastHelper.showError(state.errorMessage!);
          }
          if (state.selectedLocation != null) {
            _mapController.move(
              LatLng(
                state.selectedLocation!.latitude,
                state.selectedLocation!.longitude,
              ),
              15,
            );
          }
        },
        builder: (context, state) {
          final selected = state.selectedLocation;
          final markerPoint = selected != null
              ? LatLng(selected.latitude, selected.longitude)
              : null;

          return Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: markerPoint ?? _defaultCenter,
                  initialZoom: 13,
                  onTap: (_, latLng) {
                    context.read<LocationPickerCubit>().pickPoint(
                          latitude: latLng.latitude,
                          longitude: latLng.longitude,
                        );
                  },
                ),
                children: [
                  const OsmTileLayer(),
                  if (markerPoint != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: markerPoint,
                          width: 48,
                          height: 48,
                          child: const Icon(
                            Icons.location_pin,
                            color: Colors.red,
                            size: 44,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: ColorsManager.blue,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            selected?.detailedAddress ??
                                AppLocalizations.of(context)!
                                    .tapToSelectLocation,
                            style: Theme.of(context).textTheme.displaySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (state.isLoading)
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 16,
                bottom: 92,
                child: FloatingActionButton(
                  heroTag: 'pick_location_my_location',
                  onPressed: () =>
                      context.read<LocationPickerCubit>().locateUser(),
                  child: const Icon(Icons.my_location),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 20,
                child: CustomElevatedButton(
                  title: AppLocalizations.of(context)!.confirmLocation,
                  onPress: () {
                    if (selected == null) {
                      ToastHelper.showError(
                        AppLocalizations.of(context)!.tapToSelectLocation,
                      );
                      return;
                    }
                    Navigator.of(context).pop(selected);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
