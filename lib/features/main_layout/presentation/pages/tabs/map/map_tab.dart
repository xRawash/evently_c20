import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/core/utils/map_launcher_helper.dart';
import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:evently_app_abbas/features/events/data/models/category_model.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/map_tab_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/map_tab_state.dart';
import 'package:evently_app_abbas/features/maps/presentation/widgets/osm_tile_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapTab extends StatefulWidget {
  const MapTab({super.key});

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  static const LatLng _defaultCenter = LatLng(30.0444, 31.2357);
  final MapController _mapController = MapController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MapTabCubit, MapTabState>(
      listenWhen: (previous, current) =>
          previous.cameraMoveId != current.cameraMoveId ||
          previous.errorId != current.errorId,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ToastHelper.showError(state.errorMessage!);
        }
        if (state.cameraLat != null && state.cameraLng != null) {
          _mapController.move(LatLng(state.cameraLat!, state.cameraLng!), 14);
        }
      },
      builder: (context, state) {
        final markers = <Marker>[
          ...state.locatedEvents.map((event) {
            final isSelected = event.id == state.selectedEventId;
            return Marker(
              point: LatLng(event.latitude!, event.longitude!),
              width: isSelected ? 48 : 38,
              height: isSelected ? 48 : 38,
              child: GestureDetector(
                onTap: () => context.read<MapTabCubit>().selectEvent(event),
                child: Icon(
                  Icons.location_pin,
                  color: isSelected ? ColorsManager.blue : Colors.red,
                  size: isSelected ? 44 : 34,
                ),
              ),
            );
          }),
          if (state.userLocation != null)
            Marker(
              point: LatLng(
                state.userLocation!.latitude,
                state.userLocation!.longitude,
              ),
              width: 28,
              height: 28,
              child: Container(
                decoration: BoxDecoration(
                  color: ColorsManager.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            ),
        ];

        return Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: state.cameraLat != null && state.cameraLng != null
                    ? LatLng(state.cameraLat!, state.cameraLng!)
                    : _defaultCenter,
                initialZoom: 12,
              ),
              children: [
                const OsmTileLayer(),
                MarkerLayer(markers: markers),
              ],
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              right: 16,
              child: FloatingActionButton.small(
                heroTag: 'map_tab_my_location',
                onPressed: () => context.read<MapTabCubit>().locateUser(),
                child: const Icon(Icons.my_location),
              ),
            ),
            if (state.locatedEvents.isNotEmpty)
              Positioned(
                left: 0,
                right: 0,
                bottom: 92,
                height: 112,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.locatedEvents.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final event = state.locatedEvents[index];
                    final isSelected = event.id == state.selectedEventId;
                    return _MapEventCard(
                      event: event,
                      isSelected: isSelected,
                      onTap: () =>
                          context.read<MapTabCubit>().selectEvent(event),
                      onOpenDetails: () {
                        Navigator.pushNamed(
                          context,
                          RoutesManager.eventDetails,
                          arguments: event,
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _MapEventCard extends StatelessWidget {
  const _MapEventCard({
    required this.event,
    required this.isSelected,
    required this.onTap,
    required this.onOpenDetails,
  });

  final EventEntity event;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    final category = CategoryModel.fromId(event.categoryId);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      onDoubleTap: onOpenDetails,
      child: Container(
        width: 290,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark ? ColorsManager.dark : ColorsManager.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? ColorsManager.blue : ColorsManager.grey,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                category.imageForBrightness(Theme.of(context).brightness),
                width: 96,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onOpenDetails,
                    child: Text(
                      event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: ColorsManager.blue,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.formattedLocation ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(
                          Icons.directions,
                          color: ColorsManager.blue,
                          size: 22,
                        ),
                        onPressed: () {
                          MapLauncherHelper.openInGoogleMaps(
                            latitude: event.latitude!,
                            longitude: event.longitude!,
                            label: event.title,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
