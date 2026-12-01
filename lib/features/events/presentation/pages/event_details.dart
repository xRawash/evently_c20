import 'package:evently_app_abbas/core/extensions/date_time_ex.dart';
import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/core/utils/map_launcher_helper.dart';
import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app_abbas/features/events/data/models/category_model.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_cubit.dart';
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_state.dart';
import 'package:evently_app_abbas/features/maps/presentation/widgets/osm_tile_layer.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class EventDetails extends StatelessWidget {
  const EventDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final event = ModalRoute.of(context)!.settings.arguments as EventEntity;
    final currentUserId =
        context.select((AuthCubit cubit) => cubit.state.user?.id ?? '');
    final bool isOwner = event.ownerId == currentUserId;
    final category = CategoryModel.fromId(event.categoryId);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? ColorsManager.dark : Colors.white;
    final iconBgColor = isDark ? ColorsManager.bgDark : Colors.grey[200];

    return BlocListener<EventFormCubit, EventFormState>(
      listener: (context, state) {
        if (state.status == EventFormStatus.success &&
            state.successMessage != null) {
          ToastHelper.showSuccess(state.successMessage!);
          Navigator.of(context).pop();
        } else if (state.status == EventFormStatus.error &&
            state.errorMessage != null) {
          ToastHelper.showError(state.errorMessage!);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          actionsPadding: const EdgeInsets.only(right: 16),
          title: Text(
            AppLocalizations.of(context)!.eventDetails,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          automaticallyImplyActions: true,
          actions: isOwner
              ? [
                  Container(
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RoutesManager.updateEvent,
                          arguments: event,
                        );
                      },
                      style: IconButton.styleFrom(
                        foregroundColor: isDark
                            ? ColorsManager.blue
                            : ColorsManager.darkBlue,
                      ),
                      icon: const Icon(Icons.mode_edit_outline_outlined),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: IconButton(
                      onPressed: () =>
                          context.read<EventFormCubit>().deleteEvent(event),
                      style: IconButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ),
                ]
              : null,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image(
                    image: AssetImage(
                      category.imageForBrightness(Theme.of(context).brightness),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  event.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: isDark
                        ? Border.all(color: ColorsManager.darkBlue, width: 1)
                        : null,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: iconBgColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.calendar_month_rounded),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.dateTime.showMonthWeekDay,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          Text(
                            event.dateTime.toFormattedTime,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (event.hasLocation || event.formattedLocation != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(16),
                      border: isDark
                          ? Border.all(color: ColorsManager.darkBlue, width: 1)
                          : null,
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: iconBgColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.location_on_outlined),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            event.formattedLocation ??
                                AppLocalizations.of(context)!
                                    .locationNotSpecified,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        if (event.hasLocation)
                          TextButton.icon(
                            onPressed: () {
                              MapLauncherHelper.openInGoogleMaps(
                                latitude: event.latitude!,
                                longitude: event.longitude!,
                                label: event.title,
                              );
                            },
                            icon: const Icon(Icons.directions, size: 18),
                            label: Text(
                              AppLocalizations.of(context)!.getDirections,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                if (event.hasLocation) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 200,
                      child: FlutterMap(
                        options: MapOptions(
                          initialCenter:
                              LatLng(event.latitude!, event.longitude!),
                          initialZoom: 15,
                          interactionOptions: const InteractionOptions(
                            flags: InteractiveFlag.none,
                          ),
                          onTap: (_, __) {
                            MapLauncherHelper.openInGoogleMaps(
                              latitude: event.latitude!,
                              longitude: event.longitude!,
                              label: event.title,
                            );
                          },
                        ),
                        children: [
                          const OsmTileLayer(),
                          MarkerLayer(
                            markers: [
                              Marker(
                                point:
                                    LatLng(event.latitude!, event.longitude!),
                                width: 44,
                                height: 44,
                                child: const Icon(
                                  Icons.location_pin,
                                  color: Colors.red,
                                  size: 40,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    border: isDark
                        ? Border.all(color: ColorsManager.darkBlue, width: 1)
                        : null,
                  ),
                  child: Text(
                    event.description,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
