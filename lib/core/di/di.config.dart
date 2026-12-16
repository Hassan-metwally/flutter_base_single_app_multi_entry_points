// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../src/_client_app/addresses/data/datasources/address_datasource.dart'
    as _i63;
import '../../src/_client_app/addresses/data/repositories/address_repository_impl.dart'
    as _i1066;
import '../../src/_client_app/addresses/domain/repositories/address_repository.dart'
    as _i325;
import '../../src/_client_app/addresses/domain/usecases/add_location_use_case.dart'
    as _i806;
import '../../src/_client_app/addresses/domain/usecases/delete_location_use_case.dart'
    as _i513;
import '../../src/_client_app/addresses/domain/usecases/get_addresses_use_case.dart'
    as _i597;
import '../../src/_client_app/addresses/domain/usecases/update_address_in_address_list_usecase.dart'
    as _i1018;
import '../../src/_client_app/addresses/presentation/my_addresses/my_addresses_cubit.dart'
    as _i1021;
import '../../src/_client_app/addresses/presentation/upsert_address/upsert_address_cubit.dart'
    as _i1020;
import '../../src/_client_app/cart/data/datasource/cart_datasource.dart'
    as _i526;
import '../../src/_client_app/cart/data/repositories/cart_repository_impl.dart'
    as _i107;
import '../../src/_client_app/cart/domain/repositories/cart_repository.dart'
    as _i303;
import '../../src/_client_app/cart/domain/usecases/delete_cart_item_usecase.dart'
    as _i210;
import '../../src/_client_app/cart/domain/usecases/get_cart_items_usecase.dart'
    as _i461;
import '../../src/_client_app/cart/domain/usecases/update_cart_delivery_fees_usecase.dart'
    as _i315;
import '../../src/_client_app/cart/domain/usecases/upsert_cart_item_usecase.dart'
    as _i1033;
import '../../src/_client_app/cart/presentation/cart_page/cart_cubit.dart'
    as _i577;
import '../../src/_client_app/cart/presentation/delete_cart_item/delete_cart_item_cubit.dart'
    as _i532;
import '../../src/_client_app/cart/presentation/update_cart_delivery_fees/update_cart_delivery_fees_cubit.dart'
    as _i308;
import '../../src/_client_app/cart/presentation/upsert_cart_item/upsert_cart_item_cubit.dart'
    as _i293;
import '../../src/_client_app/client_more/data/datasources/client_more_datasource.dart'
    as _i245;
import '../../src/_client_app/client_more/data/repositories/client_more_repository_imp.dart'
    as _i463;
import '../../src/_client_app/client_more/domain/repositories/client_more_repository.dart'
    as _i391;
import '../../src/_client_app/client_more/domain/usecases/client_get_profile_use_case.dart'
    as _i393;
import '../../src/_client_app/client_more/domain/usecases/client_update_profile_use_case.dart'
    as _i116;
import '../../src/_client_app/client_more/presentation/client_more_page/client_more_cubit.dart'
    as _i894;
import '../../src/_client_app/client_more/presentation/client_personal_profile/client_personal_profile_cubit.dart'
    as _i280;
import '../../src/_provider_app/provider_more/data/datasources/provider_more_datasource.dart'
    as _i523;
import '../../src/_provider_app/provider_more/data/repositories/provider_more_repository_imp.dart'
    as _i1052;
import '../../src/_provider_app/provider_more/domain/repositories/provider_more_repository.dart'
    as _i150;
import '../../src/_provider_app/provider_more/domain/usecases/provider_get_profile_use_case.dart'
    as _i257;
import '../../src/_provider_app/provider_more/domain/usecases/provider_update_profile_use_case.dart'
    as _i1038;
import '../../src/_provider_app/provider_more/presentation/provider_more_page/provider_more_cubit.dart'
    as _i607;
import '../../src/_provider_app/provider_more/presentation/provider_personal_profile/provider_personal_profile_cubit.dart'
    as _i492;
import '../../src/ads/data/datasources/ads_datasource.dart' as _i268;
import '../../src/ads/data/repositories/ads_repository_impl.dart' as _i331;
import '../../src/ads/domain/repositories/ads_repository.dart' as _i740;
import '../../src/ads/domain/usecases/get_all_ads_usecase.dart' as _i161;
import '../../src/ads/presentation/ads/ads_cubit.dart' as _i779;
import '../../src/authentication/data/datasources/authentication_datasource.dart'
    as _i677;
import '../../src/authentication/data/repositories/authentication_repository_imp.dart'
    as _i813;
import '../../src/authentication/domain/repositories/authentication_repository.dart'
    as _i316;
import '../../src/authentication/domain/usecases/_client_register_use_case.dart'
    as _i8;
import '../../src/authentication/domain/usecases/_provider_register_use_case.dart'
    as _i59;
import '../../src/authentication/domain/usecases/can_update_phone_use_case.dart'
    as _i744;
import '../../src/authentication/domain/usecases/delete_account_use_case.dart'
    as _i83;
import '../../src/authentication/domain/usecases/login_use_case.dart' as _i86;
import '../../src/authentication/domain/usecases/logout_use_case.dart' as _i407;
import '../../src/authentication/domain/usecases/resend_otp_use_case.dart'
    as _i908;
import '../../src/authentication/domain/usecases/verify_otp_use_case.dart'
    as _i867;
import '../../src/chat/data/datasources/chat_data_source.dart' as _i542;
import '../../src/chat/data/repositories/chat_repository_imp.dart' as _i78;
import '../../src/chat/domain/repository/chat_repository.dart' as _i824;
import '../../src/chat/domain/use_cases/get_chat_information_use_case.dart'
    as _i104;
import '../../src/chat/domain/use_cases/get_chat_messages_use_case.dart'
    as _i989;
import '../../src/chat/domain/use_cases/send_chat_message_use_case.dart'
    as _i558;
import '../../src/chat/domain/use_cases/set_chat_messages_as_read_use_case.dart'
    as _i212;
import '../../src/chats_inbox/data/datasources/chats_inbox_datasource.dart'
    as _i309;
import '../../src/chats_inbox/data/repositories/chats_inbox_repository_impl.dart'
    as _i399;
import '../../src/chats_inbox/domain/repositories/chats_inbox_repository.dart'
    as _i34;
import '../../src/chats_inbox/domain/usecases/get_chats_inbox_usecase.dart'
    as _i388;
import '../../src/chats_inbox/presentation/chats_inbox_cubit.dart' as _i659;
import '../../src/common/data/datasources/common_data_source.dart' as _i500;
import '../../src/common/data/datasources/menu_common_data_source.dart'
    as _i239;
import '../../src/common/data/repositories/common_repository_imp.dart' as _i606;
import '../../src/common/data/repositories/menu_common_repository_imp.dart'
    as _i818;
import '../../src/common/domain/repositories/common_repository.dart' as _i379;
import '../../src/common/domain/repositories/menu_common_repository.dart'
    as _i64;
import '../../src/common/domain/usecases/get_banks_usecase.dart' as _i372;
import '../../src/common/domain/usecases/get_cities_usecase.dart' as _i918;
import '../../src/common/domain/usecases/get_services_usecase.dart' as _i355;
import '../../src/common/domain/usecases/language/change_langauge_use_case.dart'
    as _i44;
import '../../src/common/domain/usecases/menu/get_contact_us_data_use_case.dart'
    as _i748;
import '../../src/common/domain/usecases/menu/get_static_data_use_case.dart'
    as _i861;
import '../../src/common/domain/usecases/menu/send_contact_us_message_use_case.dart'
    as _i723;
import '../../src/common/domain/usecases/menu/toggle_enable_notification_use_case.dart'
    as _i155;
import '../../src/google_maps/data/data_sources/maps_data_source.dart' as _i401;
import '../../src/google_maps/data/repository/maps_repository_imp.dart'
    as _i683;
import '../../src/google_maps/domain/repository/maps_repository.dart' as _i410;
import '../../src/google_maps/domain/use_cases/distance/calculate_distance_usecase.dart'
    as _i703;
import '../../src/google_maps/domain/use_cases/enable_gps_and_handle_premistion.dart'
    as _i298;
import '../../src/google_maps/domain/use_cases/google_maps_api/get_location_address_use_case.dart'
    as _i532;
import '../../src/google_maps/domain/use_cases/google_maps_api/get_maps_place_details_use_case.dart'
    as _i10;
import '../../src/google_maps/domain/use_cases/google_maps_api/get_maps_search_suggestions_use_case.dart'
    as _i659;
import '../../src/google_maps/domain/use_cases/location/get_current_location_use_case.dart'
    as _i194;
import '../../src/google_maps/domain/use_cases/location/update_user_location_use_case.dart'
    as _i904;
import '../../src/notifications/data/datasources/notification_data_source.dart'
    as _i824;
import '../../src/notifications/data/repositories/notification_repository_imp.dart'
    as _i136;
import '../../src/notifications/domain/repositories/notification_repository.dart'
    as _i305;
import '../../src/notifications/domain/usecases/get_notifications_use_case.dart'
    as _i138;
import '../../src/notifications/domain/usecases/get_unreaded_notifications_count_usecase.dart'
    as _i561;
import '../../src/notifications/domain/usecases/mark_all_notifications_as_read_use_case.dart'
    as _i105;
import '../../src/notifications/domain/usecases/read_notification_usecase.dart'
    as _i541;
import '../../src/notifications/presentation/notifications_cubit.dart' as _i545;
import '../../src/rating/data/datasources/rating_datasource.dart' as _i995;
import '../../src/rating/data/repositories/rating_repository_impl.dart'
    as _i665;
import '../../src/rating/domain/repositories/rating_repository.dart' as _i482;
import '../../src/rating/domain/usecases/add_rate_usecase.dart' as _i303;
import '../../src/rating/domain/usecases/get_ratings_usecase.dart' as _i1024;
import '../../src/rating/presentation/add_rate/add_rate_cubit.dart' as _i295;
import '../../src/rating/presentation/ratings/ratings_cubit.dart' as _i158;
import '../../src/statistics/data/datasources/statistics_datasource.dart'
    as _i1069;
import '../../src/statistics/data/repositories/statistics_repository_impl.dart'
    as _i550;
import '../../src/statistics/domain/repositories/statistics_repository.dart'
    as _i581;
import '../../src/statistics/domain/usecases/get_statistics_usecase.dart'
    as _i844;
import '../../src/statistics/presentation/provider_statistics/provider_statistics_cubit.dart'
    as _i876;
import '../../src/wallet/data/datasources/wallet_datasource.dart' as _i397;
import '../../src/wallet/data/repositories/wallet_repository_imp.dart' as _i642;
import '../../src/wallet/domain/repositories/wallet_repository.dart' as _i53;
import '../../src/wallet/domain/usecases/charage_wallet_use_case.dart' as _i920;
import '../../src/wallet/domain/usecases/get_balance_use_case.dart' as _i172;
import '../../src/wallet/domain/usecases/get_wallet_history_use_case.dart'
    as _i395;
import '../../src/wallet/domain/usecases/withdraw_balance_use_case.dart'
    as _i1047;
import '../../src/wallet/presentation/_client_wallet/client_wallet_cubit.dart'
    as _i612;
import '../../src/wallet/presentation/_provider_wallet/provider_wallet_cubit.dart'
    as _i207;
import '../../src/wallet/presentation/charge_wallet/charage_wallet_cubit.dart'
    as _i165;
import '../core.dart' as _i351;
import '../data/data_source/language_cache_date_source.dart' as _i203;
import '../data/data_source/secure_storage_data_source.dart' as _i177;
import '../data/repository/language_cache_repository_imp.dart' as _i361;
import '../data/repository/secure_storage_repository_imp.dart' as _i526;
import '../data/repository/theme_repository_imp.dart' as _i715;
import '../domain/repository/theme_repository.dart' as _i984;
import 'di.dart' as _i913;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.factory<_i351.GetIsUserAuthenticatedUseCase>(
      () => _i351.GetIsUserAuthenticatedUseCase(),
    );
    gh.factory<_i361.CancelToken>(() => registerModule.dioCancelToken);
    gh.factory<_i361.Dio>(() => registerModule.dio);
    gh.factory<_i894.ClientMoreCubit>(() => _i894.ClientMoreCubit());
    gh.factory<_i607.ProviderMoreCubit>(() => _i607.ProviderMoreCubit());
    gh.lazySingleton<_i703.CalculateDistanceUsecase>(
      () => _i703.CalculateDistanceUsecase(),
    );
    gh.lazySingleton<_i298.EnableGpsAndHandlePermissionUseCase>(
      () => _i298.EnableGpsAndHandlePermissionUseCase(),
    );
    gh.factory<_i203.LanguageCacheDateSource>(
      () => _i203.LanguageCacheDateSourceImp(),
    );
    gh.factory<_i351.DioHelper>(() => _i351.DioHelper(dio: gh<_i361.Dio>()));
    gh.factory<_i500.CommonDataSource>(
      () => _i500.CommonDataSourceImp(gh<_i351.DioHelper>()),
    );
    gh.factory<_i824.NotificationDataSource>(
      () => _i824.NotificationDataSourceImp(gh<_i351.DioHelper>()),
    );
    gh.factory<_i305.NotificationRepository>(
      () => _i136.NotificationRepositoryImp(gh<_i824.NotificationDataSource>()),
    );
    gh.factory<_i995.RatingDatasource>(
      () => _i995.RatingDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i177.SecureStorageDataSource>(
      () => _i177.SecureStorageDataSourceImpl(),
    );
    gh.factory<_i63.AddressDatasource>(
      () => _i63.AddressDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i984.ThemeRepository>(() => _i715.ThemeRepositoryImp());
    gh.factory<_i401.MapsDataSource>(
      () => _i401.MapsDataSourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i379.CommonRepository>(
      () => _i606.CommonRepositoryImp(gh<_i500.CommonDataSource>()),
    );
    gh.factory<_i239.MenuCommonDataSource>(
      () => _i239.MenuCommonDataSourceImp(gh<_i351.DioHelper>()),
    );
    gh.factory<_i372.GetBanksUseCase>(
      () => _i372.GetBanksUseCase(gh<_i379.CommonRepository>()),
    );
    gh.factory<_i918.GetCitiesUseCase>(
      () => _i918.GetCitiesUseCase(gh<_i379.CommonRepository>()),
    );
    gh.factory<_i355.GetServicesUseCase>(
      () => _i355.GetServicesUseCase(gh<_i379.CommonRepository>()),
    );
    gh.factory<_i44.ChangeLanguageUseCase>(
      () => _i44.ChangeLanguageUseCase(gh<_i379.CommonRepository>()),
    );
    gh.factory<_i138.GetNotificationsUseCase>(
      () => _i138.GetNotificationsUseCase(gh<_i305.NotificationRepository>()),
    );
    gh.factory<_i561.GetUnreadedNotificationsCountUsecase>(
      () => _i561.GetUnreadedNotificationsCountUsecase(
        gh<_i305.NotificationRepository>(),
      ),
    );
    gh.factory<_i105.MarkAllNotificationsAsReadUseCase>(
      () => _i105.MarkAllNotificationsAsReadUseCase(
        gh<_i305.NotificationRepository>(),
      ),
    );
    gh.factory<_i541.ReadNotificationUseCase>(
      () => _i541.ReadNotificationUseCase(gh<_i305.NotificationRepository>()),
    );
    gh.factory<_i545.NotificationsCubit>(
      () => _i545.NotificationsCubit(
        gh<_i138.GetNotificationsUseCase>(),
        gh<_i105.MarkAllNotificationsAsReadUseCase>(),
        gh<_i561.GetUnreadedNotificationsCountUsecase>(),
        gh<_i541.ReadNotificationUseCase>(),
      ),
    );
    gh.factory<_i245.ClientMoreDatasource>(
      () => _i245.ClientMoreDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i309.ChatsInboxDatasource>(
      () => _i309.ChatsInboxDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i677.AuthenticationDatasource>(
      () => _i677.AuthenticationDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i523.ProviderMoreDatasource>(
      () => _i523.ProviderMoreDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i351.SecureStorageRepository>(
      () =>
          _i526.SecureStorageRepositoryImp(gh<_i177.SecureStorageDataSource>()),
    );
    gh.factory<_i482.RatingRepository>(
      () => _i665.RatingRepositoryImpl(gh<_i995.RatingDatasource>()),
    );
    gh.factory<_i526.CartDatasource>(
      () => _i526.CartDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i150.ProviderMoreRepository>(
      () => _i1052.ProviderMoreRepositoryImp(
        gh<_i523.ProviderMoreDatasource>(),
        gh<_i351.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i397.WalletDatasource>(
      () => _i397.WalletDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i268.AdsDatasource>(
      () => _i268.AdsDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i316.AuthenticationRepository>(
      () => _i813.AuthenticationRepositoryImp(
        gh<_i677.AuthenticationDatasource>(),
        gh<_i351.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i257.GetProviderProfileUseCase>(
      () => _i257.GetProviderProfileUseCase(gh<_i150.ProviderMoreRepository>()),
    );
    gh.factory<_i1038.ProviderUpdateProfileUseCase>(
      () => _i1038.ProviderUpdateProfileUseCase(
        gh<_i150.ProviderMoreRepository>(),
      ),
    );
    gh.factory<_i410.MapsRepository>(
      () => _i683.MapsRepositoryImp(
        gh<_i401.MapsDataSource>(),
        gh<_i351.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i351.LanguageCacheRepository>(
      () =>
          _i361.LanguageCacheRepositoryImp(gh<_i203.LanguageCacheDateSource>()),
    );
    gh.factory<_i542.ChatDataSource>(
      () => _i542.ChatDataSourceImp(gh<_i351.DioHelper>()),
    );
    gh.factory<_i1069.StatisticsDatasource>(
      () => _i1069.StatisticsDatasourceImpl(gh<_i351.DioHelper>()),
    );
    gh.factory<_i325.AddressRepository>(
      () => _i1066.AddressRepositoryImpl(gh<_i63.AddressDatasource>()),
    );
    gh.factory<_i391.ClientMoreRepository>(
      () => _i463.ClientMoreRepositoryImp(
        gh<_i245.ClientMoreDatasource>(),
        gh<_i351.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i351.DeleteAllSecureCacheUseCase>(
      () => _i351.DeleteAllSecureCacheUseCase(
        gh<_i351.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i351.DeleteCachedUserUseCase>(
      () => _i351.DeleteCachedUserUseCase(gh<_i351.SecureStorageRepository>()),
    );
    gh.factory<_i351.DeleteTokenUseCase>(
      () => _i351.DeleteTokenUseCase(gh<_i351.SecureStorageRepository>()),
    );
    gh.factory<_i351.GetCachedUserUseCase>(
      () => _i351.GetCachedUserUseCase(gh<_i351.SecureStorageRepository>()),
    );
    gh.factory<_i351.GetTokenUseCase>(
      () => _i351.GetTokenUseCase(gh<_i351.SecureStorageRepository>()),
    );
    gh.factory<_i351.SetCachedUserUseCase>(
      () => _i351.SetCachedUserUseCase(gh<_i351.SecureStorageRepository>()),
    );
    gh.factory<_i351.SetTokenUseCase>(
      () => _i351.SetTokenUseCase(gh<_i351.SecureStorageRepository>()),
    );
    gh.factory<_i532.GetMapLocationAddressUseCase>(
      () => _i532.GetMapLocationAddressUseCase(gh<_i410.MapsRepository>()),
    );
    gh.factory<_i10.GetMapsPlaceDetailsUseCase>(
      () => _i10.GetMapsPlaceDetailsUseCase(gh<_i410.MapsRepository>()),
    );
    gh.factory<_i659.GetSearchSuggestionsUseCase>(
      () => _i659.GetSearchSuggestionsUseCase(gh<_i410.MapsRepository>()),
    );
    gh.factory<_i904.UpdateUserLocationUseCase>(
      () => _i904.UpdateUserLocationUseCase(gh<_i410.MapsRepository>()),
    );
    gh.factory<_i8.ClientRegisterUseCase>(
      () => _i8.ClientRegisterUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i59.ProviderRegisterUseCase>(
      () => _i59.ProviderRegisterUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i744.CanUpdatePhoneUseCase>(
      () => _i744.CanUpdatePhoneUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i83.DeleteAccountUseCase>(
      () => _i83.DeleteAccountUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i86.LogInUseCase>(
      () => _i86.LogInUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i407.LogOutUseCase>(
      () => _i407.LogOutUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i908.ResendOtpUseCase>(
      () => _i908.ResendOtpUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i867.VerifyOtpUseCase>(
      () => _i867.VerifyOtpUseCase(gh<_i316.AuthenticationRepository>()),
    );
    gh.factory<_i581.StatisticsRepository>(
      () => _i550.StatisticsRepositoryImpl(gh<_i1069.StatisticsDatasource>()),
    );
    gh.factory<_i34.ChatsInboxRepository>(
      () => _i399.ChatsInboxRepositoryImpl(gh<_i309.ChatsInboxDatasource>()),
    );
    gh.factory<_i64.MenuCommonRepository>(
      () => _i818.MenuCommonRepositoryImp(
        gh<_i239.MenuCommonDataSource>(),
        gh<_i351.SecureStorageRepository>(),
      ),
    );
    gh.factory<_i303.CartRepository>(
      () => _i107.CartRepositoryImpl(gh<_i526.CartDatasource>()),
    );
    gh.factory<_i492.ProviderPersonalProfileCubit>(
      () => _i492.ProviderPersonalProfileCubit(
        gh<_i257.GetProviderProfileUseCase>(),
        gh<_i1038.ProviderUpdateProfileUseCase>(),
      ),
    );
    gh.factory<_i806.AddLocationUseCase>(
      () => _i806.AddLocationUseCase(gh<_i325.AddressRepository>()),
    );
    gh.factory<_i513.DeleteLocationUseCase>(
      () => _i513.DeleteLocationUseCase(gh<_i325.AddressRepository>()),
    );
    gh.factory<_i597.GetAddressesUseCase>(
      () => _i597.GetAddressesUseCase(gh<_i325.AddressRepository>()),
    );
    gh.factory<_i1018.UpdateAddressInAddressListuseCase>(
      () => _i1018.UpdateAddressInAddressListuseCase(
        gh<_i325.AddressRepository>(),
      ),
    );
    gh.factory<_i303.AddRateUsecase>(
      () => _i303.AddRateUsecase(gh<_i482.RatingRepository>()),
    );
    gh.factory<_i1024.GetRatingsUsecase>(
      () => _i1024.GetRatingsUsecase(gh<_i482.RatingRepository>()),
    );
    gh.lazySingleton<_i194.GetCurrentLocationUseCase>(
      () => _i194.GetCurrentLocationUseCase(
        gh<_i298.EnableGpsAndHandlePermissionUseCase>(),
        gh<_i532.GetMapLocationAddressUseCase>(),
        gh<_i904.UpdateUserLocationUseCase>(),
      ),
    );
    gh.factory<_i53.WalletRepository>(
      () => _i642.WalletRepositoryImp(gh<_i397.WalletDatasource>()),
    );
    gh.factory<_i351.ClearLanguageCacheUseCase>(
      () =>
          _i351.ClearLanguageCacheUseCase(gh<_i351.LanguageCacheRepository>()),
    );
    gh.factory<_i351.GetCachedLanguageUseCase>(
      () => _i351.GetCachedLanguageUseCase(gh<_i351.LanguageCacheRepository>()),
    );
    gh.factory<_i351.GetDeviceLanguageUseCase>(
      () => _i351.GetDeviceLanguageUseCase(gh<_i351.LanguageCacheRepository>()),
    );
    gh.factory<_i351.SetCachedLanguageUseCase>(
      () => _i351.SetCachedLanguageUseCase(gh<_i351.LanguageCacheRepository>()),
    );
    gh.factory<_i388.GetChatsInboxUsecase>(
      () => _i388.GetChatsInboxUsecase(gh<_i34.ChatsInboxRepository>()),
    );
    gh.factory<_i920.CharageWalletUseCase>(
      () => _i920.CharageWalletUseCase(gh<_i53.WalletRepository>()),
    );
    gh.factory<_i172.GetBalanceUseCase>(
      () => _i172.GetBalanceUseCase(gh<_i53.WalletRepository>()),
    );
    gh.factory<_i395.GetWalletHistoryUseCase>(
      () => _i395.GetWalletHistoryUseCase(gh<_i53.WalletRepository>()),
    );
    gh.factory<_i1047.WithdrawBalanceUseCase>(
      () => _i1047.WithdrawBalanceUseCase(gh<_i53.WalletRepository>()),
    );
    gh.factory<_i165.CharageWalletCubit>(
      () => _i165.CharageWalletCubit(gh<_i920.CharageWalletUseCase>()),
    );
    gh.factory<_i740.AdsRepository>(
      () => _i331.AdsRepositoryImpl(gh<_i268.AdsDatasource>()),
    );
    gh.factory<_i612.ClientWalletCubit>(
      () => _i612.ClientWalletCubit(
        gh<_i395.GetWalletHistoryUseCase>(),
        gh<_i1047.WithdrawBalanceUseCase>(),
        gh<_i172.GetBalanceUseCase>(),
      ),
    );
    gh.factory<_i207.ProviderWalletCubit>(
      () => _i207.ProviderWalletCubit(
        gh<_i395.GetWalletHistoryUseCase>(),
        gh<_i1047.WithdrawBalanceUseCase>(),
        gh<_i172.GetBalanceUseCase>(),
      ),
    );
    gh.factory<_i844.GetStatisticsUsecase>(
      () => _i844.GetStatisticsUsecase(gh<_i581.StatisticsRepository>()),
    );
    gh.factory<_i210.DeleteCartItemUsecase>(
      () => _i210.DeleteCartItemUsecase(gh<_i303.CartRepository>()),
    );
    gh.factory<_i461.GetCartItemsUsecase>(
      () => _i461.GetCartItemsUsecase(gh<_i303.CartRepository>()),
    );
    gh.factory<_i315.UpdateCartDeliveryFeesUsecase>(
      () => _i315.UpdateCartDeliveryFeesUsecase(gh<_i303.CartRepository>()),
    );
    gh.factory<_i1033.UpsertCartItemUsecase>(
      () => _i1033.UpsertCartItemUsecase(gh<_i303.CartRepository>()),
    );
    gh.factory<_i161.GetAllAdsUsecase>(
      () => _i161.GetAllAdsUsecase(gh<_i740.AdsRepository>()),
    );
    gh.factory<_i577.CartCubit>(
      () => _i577.CartCubit(gh<_i461.GetCartItemsUsecase>()),
    );
    gh.factory<_i824.ChatRepository>(
      () => _i78.ChatRepositoryImp(
        gh<_i542.ChatDataSource>(),
        gh<_i351.GetCachedUserUseCase>(),
      ),
    );
    gh.factory<_i1020.UpsertAddressCubit>(
      () => _i1020.UpsertAddressCubit(
        gh<_i806.AddLocationUseCase>(),
        gh<_i1018.UpdateAddressInAddressListuseCase>(),
      ),
    );
    gh.factory<_i748.GetContactUsDataUseCase>(
      () => _i748.GetContactUsDataUseCase(gh<_i64.MenuCommonRepository>()),
    );
    gh.factory<_i861.GetStaticDataUseCase>(
      () => _i861.GetStaticDataUseCase(gh<_i64.MenuCommonRepository>()),
    );
    gh.factory<_i723.SendContactUsMessageUseCase>(
      () => _i723.SendContactUsMessageUseCase(gh<_i64.MenuCommonRepository>()),
    );
    gh.factory<_i155.ToggleEnableNotificationUseCase>(
      () => _i155.ToggleEnableNotificationUseCase(
        gh<_i64.MenuCommonRepository>(),
      ),
    );
    gh.factory<_i393.ClientGetProfileUseCase>(
      () => _i393.ClientGetProfileUseCase(gh<_i391.ClientMoreRepository>()),
    );
    gh.factory<_i116.ClientUpdateProfileUseCase>(
      () => _i116.ClientUpdateProfileUseCase(gh<_i391.ClientMoreRepository>()),
    );
    gh.factory<_i1021.MyAddressesCubit>(
      () => _i1021.MyAddressesCubit(
        gh<_i597.GetAddressesUseCase>(),
        gh<_i513.DeleteLocationUseCase>(),
      ),
    );
    gh.factory<_i876.ProviderStatisticsCubit>(
      () => _i876.ProviderStatisticsCubit(gh<_i844.GetStatisticsUsecase>()),
    );
    gh.factory<_i104.GetChatInformationUseCase>(
      () => _i104.GetChatInformationUseCase(gh<_i824.ChatRepository>()),
    );
    gh.factory<_i989.GetChatMessagesUseCase>(
      () => _i989.GetChatMessagesUseCase(gh<_i824.ChatRepository>()),
    );
    gh.factory<_i558.SendChatMessageUseCase>(
      () => _i558.SendChatMessageUseCase(gh<_i824.ChatRepository>()),
    );
    gh.factory<_i212.SetChatMessagesAsReadUseCase>(
      () => _i212.SetChatMessagesAsReadUseCase(gh<_i824.ChatRepository>()),
    );
    gh.factory<_i659.ChatsLogCubit>(
      () => _i659.ChatsLogCubit(gh<_i388.GetChatsInboxUsecase>()),
    );
    gh.factory<_i532.DeleteCartItemCubit>(
      () => _i532.DeleteCartItemCubit(gh<_i210.DeleteCartItemUsecase>()),
    );
    gh.factory<_i158.RatingsCubit>(
      () => _i158.RatingsCubit(gh<_i1024.GetRatingsUsecase>()),
    );
    gh.factory<_i295.AddRateCubit>(
      () => _i295.AddRateCubit(gh<_i303.AddRateUsecase>()),
    );
    gh.factory<_i779.AdsCubit>(
      () => _i779.AdsCubit(gh<_i161.GetAllAdsUsecase>()),
    );
    gh.factory<_i293.UpsertCartItemCubit>(
      () => _i293.UpsertCartItemCubit(gh<_i1033.UpsertCartItemUsecase>()),
    );
    gh.factory<_i308.UpdateCartDeliveryFeesCubit>(
      () => _i308.UpdateCartDeliveryFeesCubit(
        gh<_i315.UpdateCartDeliveryFeesUsecase>(),
      ),
    );
    gh.factory<_i280.ClientPersonalProfileCubit>(
      () => _i280.ClientPersonalProfileCubit(
        gh<_i393.ClientGetProfileUseCase>(),
        gh<_i116.ClientUpdateProfileUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i913.RegisterModule {}
