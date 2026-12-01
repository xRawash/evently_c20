import 'package:evently_app_abbas/core/extensions/date_time_ex.dart';
import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app_abbas/features/events/data/models/category_model.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key, required this.event});

  final EventEntity event;

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit cubit) => cubit.state.user);
    final bool isFavourite = user?.favEvents.contains(event.id) ?? false;
    final category = CategoryModel.fromId(event.categoryId);

    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          RoutesManager.eventDetails,
          arguments: event,
        );
      },
      child: Container(
        width: double.infinity,
        height: 193,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(
              category.imageForBrightness(Theme.of(context).brightness),
            ),
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: ColorsManager.grey, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    event.dateTime.showMonthWeekDay,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
              const Spacer(),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          event.title,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      InkWell(
                        onTap: () => context.read<HomeCubit>().toggleFavorite(
                              userId: user?.id ?? '',
                              eventId: event.id,
                              isCurrentlyFavorite: isFavourite,
                            ),
                        child: Icon(
                          isFavourite
                              ? Icons.favorite_outlined
                              : Icons.favorite_outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
