import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:evently_app_abbas/models/event_model.dart';
import 'package:evently_app_abbas/models/user_model.dart';
import 'package:evently_app_abbas/view_models/event_form_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../core/extensions/date_time_ex.dart';

class EventDetails extends StatefulWidget {
  const EventDetails({super.key});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  @override
  Widget build(BuildContext context) {
    final event = ModalRoute.of(context)!.settings.arguments as EventModel;
    EventFormViewModel eventFormViewModel =
        Provider.of<EventFormViewModel>(context);
    bool isOwner = event.ownerId == (UserModel.loggedInUser?.id ?? '');
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? ColorsManager.dark : Colors.white;
    final iconBgColor = isDark ? ColorsManager.bgDark : Colors.grey[200];

    return Scaffold(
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
                      foregroundColor:
                          isDark ? ColorsManager.blue : ColorsManager.darkBlue,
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
                    onPressed: () async {
                      final nav = Navigator.of(context);
                      bool success =
                          await eventFormViewModel.deleteEvent(event);
                      if (!mounted) return;
                      if (success) {
                        Fluttertoast.showToast(
                          msg: "Event Deleted Successfully",
                          backgroundColor: Colors.green,
                          textColor: Colors.white,
                          fontSize: 16.0,
                        );
                        nav.pop();
                      }
                    },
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
                    event.category
                        .imageForBrightness(Theme.of(context).brightness),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(event.title, style: Theme.of(context).textTheme.titleMedium),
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
    );
  }
}
