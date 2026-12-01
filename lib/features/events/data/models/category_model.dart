import 'package:evently_app_abbas/core/sources/assets_manager.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:evently_app_abbas/prefs_manager/prefs_manager.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  String name;
  IconData icon;
  String lightImage;
  String darkImage;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.lightImage,
    String? darkImage,
  }) : darkImage = darkImage ?? lightImage;

  String imageForBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? darkImage : lightImage;

  String get image =>
      PrefsManager.getSavedTheme() == ThemeMode.dark ? darkImage : lightImage;

  static CategoryModel fromId(String id) {
    return categories.firstWhere(
      (category) => category.id == id,
      orElse: () => categories.first,
    );
  }

  static List<CategoryModel> get categories {
    final Locale locale = Locale(PrefsManager.getSavedLanguage() ?? 'en');
    final AppLocalizations l10n = lookupAppLocalizations(locale);

    return [
      CategoryModel(
        id: '1',
        name: l10n.sports,
        icon: Icons.sports_football,
        lightImage: ImageAssets.sportLight,
        darkImage: ImageAssets.sportDark,
      ),
      CategoryModel(
        id: '2',
        name: l10n.bookClub,
        icon: Icons.bookmark_add_rounded,
        lightImage: ImageAssets.bookClubLight,
        darkImage: ImageAssets.bookClubDark,
      ),
      CategoryModel(
        id: '3',
        name: l10n.birthday,
        icon: Icons.cake_outlined,
        lightImage: ImageAssets.birthdayLight,
        darkImage: ImageAssets.birthdayDark,
      ),
      CategoryModel(
        id: '4',
        name: l10n.meeting,
        icon: Icons.laptop_chromebook,
        lightImage: ImageAssets.meetingLight,
        darkImage: ImageAssets.meetingDark,
      ),
      CategoryModel(
        id: '5',
        name: l10n.exhibition,
        icon: Icons.water_drop_rounded,
        lightImage: ImageAssets.exhibitionLight,
        darkImage: ImageAssets.exhibitionDark,
      ),
    ];
  }
}