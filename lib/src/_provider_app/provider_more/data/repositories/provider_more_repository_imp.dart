import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../../../common/data/models/users/api_provider_model.dart';
import '../../../../common/domain/entities/users/provider_entity.dart';
import '../../../../select_role/app_role.dart';
import '../../domain/repositories/provider_more_repository.dart';
import '../../domain/usecases/provider_update_profile_use_case.dart';
import '../datasources/provider_more_datasource.dart';

@Injectable(as: ProviderMoreRepository)
class ProviderMoreRepositoryImp implements ProviderMoreRepository {
  final ProviderMoreDatasource _datasource;
  final SecureStorageRepository _secureStorage;

  const ProviderMoreRepositoryImp(this._datasource, this._secureStorage);

  @override
  DomainServiceType<ProviderEntity> getUserData() async {
    return await failureCollect<ProviderEntity>(() async {
      final result = await _datasource.getUserData();
      final data = ApiProviderModel.fromJson(result['data']["user"]);
      return Right(data.map);
    });
  }

  @override
  DomainServiceType<ProviderEntity> updateUserData(ProviderUpdateProfileParams params) async {
    return await failureCollect<ProviderEntity>(() async {
      final result = await _datasource.updateUserData(params);
      ProviderEntity provider = ApiProviderModel.fromJson(result['data']["user"]).map;
      provider = provider.copyWith(currentAppRole: AppRoleEnum.provider);
      await _secureStorage.setCachedUser(provider.mapToCacheEntity);
      return Right(provider);
    });
  }
}
