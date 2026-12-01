import 'package:evently_app_abbas/core/sources/assets_manager.dart';
import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/widgets/custom_tab_bar.dart';
import 'package:evently_app_abbas/core/widgets/event_item.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_state.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:evently_app_abbas/features/events/data/models/category_model.dart';
import 'package:evently_app_abbas/providers/config_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final ConfigProvider configProvider = Provider.of<ConfigProvider>(context);
    final userName =
        context.select((AuthCubit cubit) => cubit.state.user?.name ?? '');

    final allCategory = CategoryModel(
      id: '0',
      name: AppLocalizations.of(context)!.all,
      icon: Icons.all_inclusive,
      lightImage: ImageAssets.meetingLight,
      darkImage: ImageAssets.meetingDark,
    );
    final categories = [allCategory, ...CategoryModel.categories];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.welcomeBack,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      userName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    configProvider.changeAppTheme(
                      configProvider.isDark ? ThemeMode.light : ThemeMode.dark,
                    );
                  },
                  icon: configProvider.isDark
                      ? const Icon(Icons.light_mode_rounded)
                      : const Icon(Icons.dark_mode_rounded),
                ),
                const SizedBox(width: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 8,
                    ),
                    child: InkWell(
                      onTap: () {
                        configProvider.changeAppLanguage(
                          configProvider.isEnglish ? 'ar' : 'en',
                        );
                      },
                      child: Text(
                        configProvider.isEnglish ? 'AR' : 'EN',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                final initialCategory = categories.firstWhere(
                  (c) => c.id == state.selectedCategoryId,
                  orElse: () => allCategory,
                );
                return Expanded(
                  child: Column(
                    children: [
                      CustomTabBar(
                        categories: categories,
                        initialCategory: initialCategory,
                        onSelectedCategoryClicked: (category) {
                          context.read<HomeCubit>().selectCategory(category.id);
                        },
                        selectedBgColor: ColorsManager.darkBlue,
                        selectedFgColor: ColorsManager.white,
                        unSelectedBgColor: ColorsManager.white,
                        unSelectedFgColor: ColorsManager.black,
                      ),
                      Expanded(
                        child: _buildEventsList(state),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventsList(HomeState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.errorMessage != null) {
      return Center(child: Text(state.errorMessage!));
    }
    return ListView.separated(
      padding: const EdgeInsets.only(top: 16),
      itemBuilder: (context, index) => EventItem(event: state.events[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemCount: state.events.length,
    );
  }
}
