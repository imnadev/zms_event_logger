// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:event_logger/common/di/app_module.dart' as _i778;
import 'package:event_logger/data/logger_api.dart' as _i466;
import 'package:event_logger/data/logger_repo_impl.dart' as _i389;
import 'package:event_logger/data/logger_store.dart' as _i838;
import 'package:event_logger/domain/repo/logger_repo.dart' as _i1010;
import 'package:event_logger/presentation/main/management/main_manager.dart'
    as _i256;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i838.LoggerStore>(() => _i838.LoggerStore());
    gh.lazySingleton<_i466.LoggerApi>(() => _i466.LoggerApi(gh<_i361.Dio>()));
    gh.factory<_i1010.LoggerRepo>(() => _i389.LoggerRepoImpl(
          gh<_i466.LoggerApi>(),
          gh<_i838.LoggerStore>(),
        ));
    gh.factory<_i256.MainManager>(
        () => _i256.MainManager(gh<_i1010.LoggerRepo>()));
    return this;
  }
}

class _$AppModule extends _i778.AppModule {}
