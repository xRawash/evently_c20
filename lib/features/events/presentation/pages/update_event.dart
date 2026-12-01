import 'package:evently_app_abbas/core/extensions/date_time_ex.dart';
import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:evently_app_abbas/core/widgets/custom_elevted_button.dart';
import 'package:evently_app_abbas/core/widgets/custom_tab_bar.dart';
import 'package:evently_app_abbas/core/widgets/custom_text_form_field.dart';
import 'package:evently_app_abbas/core/widgets/cutom_text_button.dart';
import 'package:evently_app_abbas/features/events/data/models/category_model.dart';
import 'package:evently_app_abbas/features/events/domain/entities/event_entity.dart';
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_cubit.dart';
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_state.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
      final event = ModalRoute.of(context)!.settings.arguments as EventEntity;
      titleController.text = event.title;
      descriptionController.text = event.description;
      context.read<EventFormCubit>().initForUpdate(event);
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
    final event = ModalRoute.of(context)!.settings.arguments as EventEntity;

    return GestureDetector(
      onTap: _unfocusAll,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(title: Text(AppLocalizations.of(context)!.editEvent)),
        body: BlocConsumer<EventFormCubit, EventFormState>(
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
          builder: (context, state) {
            final selectedCategory =
                CategoryModel.fromId(state.selectedCategoryId);
            return Padding(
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
                          border:
                              Border.all(color: ColorsManager.grey, width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          clipBehavior: Clip.hardEdge,
                          child: Image.asset(
                            selectedCategory.imageForBrightness(
                              Theme.of(context).brightness,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      CustomTabBar(
                        categories: CategoryModel.categories,
                        initialCategory: selectedCategory,
                        selectedBgColor: ColorsManager.darkBlue,
                        selectedFgColor: ColorsManager.white,
                        unSelectedBgColor: ColorsManager.white,
                        unSelectedFgColor: ColorsManager.black,
                        onSelectedCategoryClicked: (category) {
                          _unfocusAll();
                          context
                              .read<EventFormCubit>()
                              .selectCategory(category.id);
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
                        hintText:
                            AppLocalizations.of(context)!.eventDescription,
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
                            state.dateTime.toFormattedDate,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          const Spacer(),
                          CustomTextButton(
                            text: AppLocalizations.of(context)!.chooseDate,
                            onTap: () => _pickDate(state.dateTime),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.access_time),
                          const SizedBox(width: 8),
                          Text(
                            state.dateTime.toFormattedTime,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          const Spacer(),
                          CustomTextButton(
                            text: AppLocalizations.of(context)!.chooseTime,
                            onTap: () => _pickTime(state.timeOfDay),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      state.status == EventFormStatus.loading
                          ? const Center(child: CircularProgressIndicator())
                          : CustomElevatedButton(
                              title: AppLocalizations.of(context)!.updateEvent,
                              onPress: () {
                                _unfocusAll();
                                if (_formKey.currentState?.validate() ??
                                    false) {
                                  context.read<EventFormCubit>().updateEvent(
                                        originalEvent: event,
                                        title: titleController.text,
                                        description: descriptionController.text,
                                      );
                                }
                              },
                            ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _pickDate(DateTime currentDateTime) async {
    _unfocusAll();
    final cubit = context.read<EventFormCubit>();
    final now = DateTime.now();
    final defaultLastDate = now.add(const Duration(days: 365));
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: currentDateTime.isBefore(now) ? currentDateTime : now,
      lastDate: currentDateTime.isAfter(defaultLastDate)
          ? currentDateTime
          : defaultLastDate,
      initialDate: currentDateTime,
    );
    _unfocusAll();
    if (pickedDate != null) cubit.setDate(pickedDate);
  }

  Future<void> _pickTime(TimeOfDay currentTime) async {
    _unfocusAll();
    final cubit = context.read<EventFormCubit>();
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );
    _unfocusAll();
    if (pickedTime != null) cubit.setTime(pickedTime);
  }
}
