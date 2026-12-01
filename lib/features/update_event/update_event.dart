import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/widgets/custom_tab_bar.dart';
import 'package:evently_app_abbas/core/widgets/custom_text_form_field.dart';
import 'package:evently_app_abbas/models/category_model.dart';
import 'package:evently_app_abbas/view_models/event_form_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../core/extensions/date_time_ex.dart';
import '../../core/widgets/custom_elevted_button.dart';
import '../../core/widgets/cutom_text_button.dart';
import '../../l10n/app_localizations.dart';
import '../../models/event_model.dart';

class UpdateEvent extends StatefulWidget {
  const UpdateEvent({super.key});

  @override
  State<UpdateEvent> createState() => _UpdateEventState();
}

class _UpdateEventState extends State<UpdateEvent> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late FocusNode titleFocusNode;
  late FocusNode descriptionFocusNode;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _didInit = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    titleFocusNode = FocusNode();
    descriptionFocusNode = FocusNode();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInit) {
      final event = ModalRoute.of(context)!.settings.arguments as EventModel;
      final eventFormViewModel =
          Provider.of<EventFormViewModel>(context, listen: false);
      titleController.text = event.title;
      descriptionController.text = event.description;
      eventFormViewModel.initForUpdate(event, notify: false);
      _didInit = true;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    titleFocusNode.dispose();
    descriptionFocusNode.dispose();
    super.dispose();
  }

  void _unfocusAll() {
    titleFocusNode.unfocus();
    descriptionFocusNode.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final event = ModalRoute.of(context)!.settings.arguments as EventModel;
    EventFormViewModel eventFormViewModel = Provider.of<EventFormViewModel>(context);

    return GestureDetector(
      onTap: _unfocusAll,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(title: Text(AppLocalizations.of(context)!.editEvent)),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: ColorsManager.grey, width: 2),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      clipBehavior: Clip.hardEdge,
                      child: Image.asset(
                        eventFormViewModel.selectedCategory
                            .imageForBrightness(Theme.of(context).brightness),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTabBar(
                    categories: CategoryModel.categories,
                    initialCategory: eventFormViewModel.selectedCategory,
                    selectedBgColor: ColorsManager.darkBlue,
                    selectedFgColor: ColorsManager.white,
                    unSelectedBgColor: ColorsManager.white,
                    unSelectedFgColor: ColorsManager.black,
                    onSelectedCategoryClicked: (category) {
                      _unfocusAll();
                      eventFormViewModel.selectCategory(category);
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.title,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  CustomTextFormField(
                    hintText: AppLocalizations.of(context)!.eventTitle,
                    controller: titleController,
                    focusNode: titleFocusNode,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Title is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.description,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  CustomTextFormField(
                    hintText: AppLocalizations.of(context)!.eventDescription,
                    lines: 4,
                    controller: descriptionController,
                    focusNode: descriptionFocusNode,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Description is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.date_range_outlined),
                      const SizedBox(width: 8),
                      Text(
                        eventFormViewModel.currentDateTime.toFormattedDate,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const Spacer(),
                      CustomTextButton(
                        text: AppLocalizations.of(context)!.chooseDate,
                        onTap: () => _chooseEventDate(eventFormViewModel),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.access_time),
                      const SizedBox(width: 8),
                      Text(
                        eventFormViewModel.currentDateTime.toFormattedTime,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const Spacer(),
                      CustomTextButton(
                        text: AppLocalizations.of(context)!.chooseTime,
                        onTap: () => _chooseEventTime(eventFormViewModel),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  eventFormViewModel.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : CustomElevatedButton(
                          title: AppLocalizations.of(context)!.updateEvent,
                          onPress: () => _updateEvent(eventFormViewModel, event),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _chooseEventDate(EventFormViewModel viewModel) async {
    _unfocusAll();
    final now = DateTime.now();
    final initialDate = viewModel.currentDateTime;
    final firstDate = initialDate.isBefore(now) ? initialDate : now;
    final defaultLastDate = now.add(const Duration(days: 365));
    final lastDate =
        initialDate.isAfter(defaultLastDate) ? initialDate : defaultLastDate;

    DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDate: initialDate,
    );
    _unfocusAll();

    if (pickedDate != null) {
      viewModel.setDate(pickedDate);
    }
  }

  void _chooseEventTime(EventFormViewModel viewModel) async {
    _unfocusAll();
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: viewModel.currentTime,
    );
    _unfocusAll();

    if (pickedTime != null) {
      viewModel.setTime(pickedTime);
    }
  }

  void _updateEvent(EventFormViewModel viewModel, EventModel event) async {
    _unfocusAll();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final nav = Navigator.of(context);
    bool success = await viewModel.updateEvent(
      originalEvent: event,
      title: titleController.text,
      description: descriptionController.text,
    );
    if (!mounted) return;
    if (success) {
      Fluttertoast.showToast(
        msg: 'Event updated successfully',
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.grey,
        textColor: Colors.white,
        fontSize: 16,
      );
      nav.pop();
    }
  }
}
