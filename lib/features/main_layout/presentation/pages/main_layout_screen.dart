import 'package:evently_app_abbas/core/sources/routes_manager.dart';
import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_state.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/pages/tabs/fav/fav.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/pages/tabs/home/home.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/pages/tabs/map/map_tab.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/pages/tabs/profile/profile.dart';
import 'package:evently_app_abbas/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int tappedIndex = 0;
  final List<Widget> tabs = const [
    Home(),
    MapTab(),
    Favourite(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listenWhen: (previous, current) =>
          previous.feedbackId != current.feedbackId &&
          current.feedbackMessage != null,
      listener: (context, state) {
        if (state.isFeedbackError) {
          ToastHelper.showError(state.feedbackMessage!);
        } else {
          ToastHelper.showSuccess(state.feedbackMessage!);
        }
      },
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: tabs[tappedIndex],
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, RoutesManager.createEvent);
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: _buildBottomNavBar,
      ),
    );
  }

  void _onTap(int newIndex) {
    setState(() {
      tappedIndex = newIndex;
    });
  }

  Widget get _buildBottomNavBar {
    return BottomNavigationBar(
      currentIndex: tappedIndex,
      onTap: _onTap,
      items: [
        BottomNavigationBarItem(
          icon: Icon(tappedIndex == 0 ? Icons.home : Icons.home_outlined),
          label: AppLocalizations.of(context)!.home,
        ),
        BottomNavigationBarItem(
          icon: Icon(
            tappedIndex == 1 ? Icons.location_on : Icons.location_on_outlined,
          ),
          label: AppLocalizations.of(context)!.map,
        ),
        BottomNavigationBarItem(
          icon: Icon(
            tappedIndex == 2 ? Icons.favorite : Icons.favorite_border,
          ),
          label: AppLocalizations.of(context)!.fav,
        ),
        BottomNavigationBarItem(
          icon: Icon(
            tappedIndex == 3 ? Icons.person_2 : Icons.person_2_outlined,
          ),
          label: AppLocalizations.of(context)!.profile,
        ),
      ],
    );
  }
}
