import 'package:evently_app_abbas/core/sources/assets_manager.dart';
import 'package:evently_app_abbas/core/sources/colors_manager.dart';
import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:evently_app_abbas/models/user_model.dart';
import 'package:evently_app_abbas/providers/config_provider.dart';
import 'package:evently_app_abbas/view_models/auth_view_model.dart';
import 'package:evently_app_abbas/view_models/fav_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    ConfigProvider configProvider = Provider.of<ConfigProvider>(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 8),
        child: Column(
          children: [
            Image.asset(ImageAssets.profilePic),
            const SizedBox(height: 16),
            Text(
              UserModel.loggedInUser?.name ?? '',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              UserModel.loggedInUser?.email ?? '',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: 32),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      AppLocalizations.of(context)!.darkMode,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const Spacer(),
                    Switch(
                      activeTrackColor: ColorsManager.blue,
                      value: configProvider.isDark,
                      onChanged: (isDarkEnabled) {
                        if (isDarkEnabled) {
                          configProvider.changeAppTheme(ThemeMode.dark);
                        } else {
                          configProvider.changeAppTheme(ThemeMode.light);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      AppLocalizations.of(context)!.language,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const Spacer(),
                    DropdownButton<String>(
                      value: configProvider.isEnglish
                          ? AppLocalizations.of(context)!.english
                          : AppLocalizations.of(context)!.arabic,
                      icon: const Icon(Icons.arrow_forward_ios_outlined),
                      underline: Container(),
                      items: [
                        AppLocalizations.of(context)!.english,
                        AppLocalizations.of(context)!.arabic,
                      ]
                          .map(
                            (val) => DropdownMenuItem(
                              value: val,
                              child: Text(val),
                            ),
                          )
                          .toList(),
                      onChanged: (newLang) {
                        if (newLang == AppLocalizations.of(context)!.english) {
                          configProvider.changeAppLanguage('en');
                        } else {
                          configProvider.changeAppLanguage('ar');
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () async {
                    final nav = Navigator.of(context);
                    final favViewModel = context.read<FavViewModel>();
                    await context.read<AuthViewModel>().signOut();
                    favViewModel.clearSearch();
                    nav.pushNamedAndRemoveUntil(
                      RoutesManager.login,
                      (route) => false,
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.logout,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const Spacer(),
                      const Icon(Icons.logout),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
