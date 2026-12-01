// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:evently_app_abbas/core/di/dependency_injection.dart' as _i240;
import 'package:evently_app_abbas/features/auth/data/data_sources/auth_data_source.dart'
    as _i629;
import 'package:evently_app_abbas/features/auth/data/data_sources/auth_firestore_data_source_impl.dart'
    as _i580;
import 'package:evently_app_abbas/features/auth/data/repositories/auth_repository_impl.dart'
    as _i489;
import 'package:evently_app_abbas/features/auth/domain/repositories/auth_repository.dart'
    as _i987;
import 'package:evently_app_abbas/features/auth/domain/use_cases/get_current_user_use_case.dart'
    as _i7;
import 'package:evently_app_abbas/features/auth/domain/use_cases/login_use_case.dart'
    as _i94;
import 'package:evently_app_abbas/features/auth/domain/use_cases/login_with_google_use_case.dart'
    as _i502;
import 'package:evently_app_abbas/features/auth/domain/use_cases/register_use_case.dart'
    as _i566;
import 'package:evently_app_abbas/features/auth/domain/use_cases/sign_out_use_case.dart'
    as _i868;
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_cubit.dart'
    as _i963;
import 'package:evently_app_abbas/features/events/data/data_sources/event_data_source.dart'
    as _i888;
import 'package:evently_app_abbas/features/events/data/data_sources/event_firestore_data_source_impl.dart'
    as _i365;
import 'package:evently_app_abbas/features/events/data/repositories/event_repository_impl.dart'
    as _i572;
import 'package:evently_app_abbas/features/events/domain/repositories/event_repository.dart'
    as _i710;
import 'package:evently_app_abbas/features/events/domain/use_cases/create_event_use_case.dart'
    as _i1016;
import 'package:evently_app_abbas/features/events/domain/use_cases/delete_event_use_case.dart'
    as _i194;
import 'package:evently_app_abbas/features/events/domain/use_cases/get_events_stream_use_case.dart'
    as _i648;
import 'package:evently_app_abbas/features/events/domain/use_cases/get_fav_events_stream_use_case.dart'
    as _i1047;
import 'package:evently_app_abbas/features/events/domain/use_cases/toggle_favorite_use_case.dart'
    as _i816;
import 'package:evently_app_abbas/features/events/domain/use_cases/update_event_use_case.dart'
    as _i801;
import 'package:evently_app_abbas/features/events/presentation/cubit/event_form_cubit.dart'
    as _i874;
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/fav_cubit.dart'
    as _i1020;
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/home_cubit.dart'
    as _i1019;
import 'package:evently_app_abbas/features/main_layout/presentation/cubit/map_tab_cubit.dart'
    as _i779;
import 'package:evently_app_abbas/features/maps/data/data_sources/location_data_source.dart'
    as _i484;
import 'package:evently_app_abbas/features/maps/data/data_sources/location_data_source_impl.dart'
    as _i880;
import 'package:evently_app_abbas/features/maps/data/repositories/location_repository_impl.dart'
    as _i430;
import 'package:evently_app_abbas/features/maps/domain/repositories/location_repository.dart'
    as _i941;
import 'package:evently_app_abbas/features/maps/domain/use_cases/get_address_from_coordinates_use_case.dart'
    as _i898;
import 'package:evently_app_abbas/features/maps/domain/use_cases/get_current_location_use_case.dart'
    as _i39;
import 'package:evently_app_abbas/features/maps/presentation/cubit/location_picker_cubit.dart'
    as _i11;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => firebaseModule.firebaseFirestore,
    );
    gh.lazySingleton<_i116.GoogleSignIn>(() => firebaseModule.googleSignIn);
    gh.lazySingleton<_i484.LocationDataSource>(
      () => _i880.LocationDataSourceImpl(),
    );
    gh.lazySingleton<_i629.AuthDataSource>(
      () => _i580.AuthFirestoreDataSourceImpl(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
        gh<_i116.GoogleSignIn>(),
      ),
    );
    gh.lazySingleton<_i941.LocationRepository>(
      () => _i430.LocationRepositoryImpl(gh<_i484.LocationDataSource>()),
    );
    gh.factory<_i898.GetAddressFromCoordinatesUseCase>(
      () => _i898.GetAddressFromCoordinatesUseCase(
        gh<_i941.LocationRepository>(),
      ),
    );
    gh.factory<_i39.GetCurrentLocationUseCase>(
      () => _i39.GetCurrentLocationUseCase(gh<_i941.LocationRepository>()),
    );
    gh.factory<_i11.LocationPickerCubit>(
      () => _i11.LocationPickerCubit(
        gh<_i39.GetCurrentLocationUseCase>(),
        gh<_i898.GetAddressFromCoordinatesUseCase>(),
      ),
    );
    gh.lazySingleton<_i888.EventDataSource>(
      () => _i365.EventFirestoreDataSourceImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i987.AuthRepository>(
      () => _i489.AuthRepositoryImpl(gh<_i629.AuthDataSource>()),
    );
    gh.factory<_i7.GetCurrentUserUseCase>(
      () => _i7.GetCurrentUserUseCase(gh<_i987.AuthRepository>()),
    );
    gh.factory<_i94.LoginUseCase>(
      () => _i94.LoginUseCase(gh<_i987.AuthRepository>()),
    );
    gh.factory<_i502.LoginWithGoogleUseCase>(
      () => _i502.LoginWithGoogleUseCase(gh<_i987.AuthRepository>()),
    );
    gh.factory<_i566.RegisterUseCase>(
      () => _i566.RegisterUseCase(gh<_i987.AuthRepository>()),
    );
    gh.factory<_i868.SignOutUseCase>(
      () => _i868.SignOutUseCase(gh<_i987.AuthRepository>()),
    );
    gh.lazySingleton<_i710.EventRepository>(
      () => _i572.EventRepositoryImpl(gh<_i888.EventDataSource>()),
    );
    gh.factory<_i1016.CreateEventUseCase>(
      () => _i1016.CreateEventUseCase(gh<_i710.EventRepository>()),
    );
    gh.factory<_i194.DeleteEventUseCase>(
      () => _i194.DeleteEventUseCase(gh<_i710.EventRepository>()),
    );
    gh.factory<_i648.GetEventsStreamUseCase>(
      () => _i648.GetEventsStreamUseCase(gh<_i710.EventRepository>()),
    );
    gh.factory<_i1047.GetFavEventsStreamUseCase>(
      () => _i1047.GetFavEventsStreamUseCase(gh<_i710.EventRepository>()),
    );
    gh.factory<_i816.ToggleFavoriteUseCase>(
      () => _i816.ToggleFavoriteUseCase(gh<_i710.EventRepository>()),
    );
    gh.factory<_i801.UpdateEventUseCase>(
      () => _i801.UpdateEventUseCase(gh<_i710.EventRepository>()),
    );
    gh.factory<_i963.AuthCubit>(
      () => _i963.AuthCubit(
        gh<_i94.LoginUseCase>(),
        gh<_i566.RegisterUseCase>(),
        gh<_i502.LoginWithGoogleUseCase>(),
        gh<_i7.GetCurrentUserUseCase>(),
        gh<_i868.SignOutUseCase>(),
      ),
    );
    gh.factory<_i1020.FavCubit>(
      () => _i1020.FavCubit(
        gh<_i1047.GetFavEventsStreamUseCase>(),
        gh<_i816.ToggleFavoriteUseCase>(),
      ),
    );
    gh.factory<_i1019.HomeCubit>(
      () => _i1019.HomeCubit(
        gh<_i648.GetEventsStreamUseCase>(),
        gh<_i816.ToggleFavoriteUseCase>(),
      ),
    );
    gh.factory<_i874.EventFormCubit>(
      () => _i874.EventFormCubit(
        gh<_i1016.CreateEventUseCase>(),
        gh<_i801.UpdateEventUseCase>(),
        gh<_i194.DeleteEventUseCase>(),
      ),
    );
    gh.factory<_i779.MapTabCubit>(
      () => _i779.MapTabCubit(
        gh<_i648.GetEventsStreamUseCase>(),
        gh<_i39.GetCurrentLocationUseCase>(),
      ),
    );
    return this;
  }
}

class _$FirebaseModule extends _i240.FirebaseModule {}
