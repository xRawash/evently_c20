import 'package:evently_app_abbas/core/di/dependency_injection.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app_abbas/features/auth/presentation/pages/login_screen.dart';
import 'package:evently_app_abbas/features/auth/presentation/pages/register_screen.dart';
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_cubit.dart';
import 'package:evently_app_abbas/features/events/presentation/pages/create_event_screen.dart';
import 'package:evently_app_abbas/features/events/presentation/pages/event_details.dart';
import 'package:evently_app_abbas/features/events/presentation/pages/update_event.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/fav_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/map_tab_cubit.dart';
import 'package:evently_app_abbas/features/main_layout/presentation/pages/main_layout_screen.dart';
import 'package:evently_app_abbas/features/maps/presentation/cubit/location_picker_cubit.dart';
import 'package:evently_app_abbas/features/maps/presentation/pages/pick_location_screen.dart';
import 'package:evently_app_abbas/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RoutesManager {
  static const String register = '/register';
  static const String login = '/login';
  static const String mainLayout = '/mainLayout';
  static const String createEvent = '/createEvent';
  static const String onboarding = '/onboarding';
  static const String eventDetails = '/eventDetails';
  static const String updateEvent = '/updateEvent';
  static const String pickLocation = '/pickLocation';

  static Route? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case register:
        return CupertinoPageRoute(builder: (_) => const RegisterScreen());
      case login:
        return CupertinoPageRoute(builder: (_) => const LoginScreen());
      case mainLayout:
        return CupertinoPageRoute(
          builder: (context) {
            final userId = context.read<AuthCubit>().state.user?.id ?? '';
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (_) => getIt<HomeCubit>()..loadEvents(),
                ),
                BlocProvider(
                  create: (_) => getIt<MapTabCubit>()..loadMapEvents(),
                ),
                BlocProvider(
                  create: (_) => getIt<FavCubit>()..loadFavEvents(userId),
                ),
              ],
              child: const MainLayoutScreen(),
            );
          },
        );
      case createEvent:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<EventFormCubit>(),
            child: const CreateEventScreen(),
          ),
        );
      case onboarding:
        return CupertinoPageRoute(builder: (_) => const OnboardingScreen());
      case eventDetails:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<EventFormCubit>(),
            child: const EventDetails(),
          ),
          settings: settings,
        );
      case updateEvent:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<EventFormCubit>(),
            child: const UpdateEvent(),
          ),
          settings: settings,
        );
      case pickLocation:
        return CupertinoPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LocationPickerCubit>(),
            child: const PickLocationScreen(),
          ),
          settings: settings,
        );
      default:
        return null;
    }
  }
}
