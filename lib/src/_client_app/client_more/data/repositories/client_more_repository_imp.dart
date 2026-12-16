import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../../../common/data/models/users/api_client_model.dart';
import '../../../../common/domain/entities/users/client_entity.dart';
import '../../../../select_role/app_role.dart';
import '../../domain/repositories/client_more_repository.dart';
import '../../domain/usecases/client_update_profile_use_case.dart';
import '../datasources/client_more_datasource.dart';

@Injectable(as: ClientMoreRepository)
class ClientMoreRepositoryImp implements ClientMoreRepository {
  final ClientMoreDatasource _datasource;
  final SecureStorageRepository _secureStorage;

  const ClientMoreRepositoryImp(this._datasource, this._secureStorage);
  @override
  DomainServiceType<ClientEntity> getClientData() async {
    return await failureCollect<ClientEntity>(() async {
      final result = await _datasource.getClientData();
      ClientEntity client = ApiClientModel.fromJson(result['data']["user"]).map;
      client = client.copyWith(currentAppRole: AppRoleEnum.client);
      await _secureStorage.setCachedUser(client.mapToCacheEntity);
      return Right(client);
    });
  }

  @override
  DomainServiceType<ClientEntity> updateClientData(ClientUpdateProfileParams params) async {
    return await failureCollect<ClientEntity>(() async {
      final result = await _datasource.updateClientData(params);
      final ClientEntity data = ApiClientModel.fromJson(result['data']["user"]).map;
      await _secureStorage.setCachedUser(data.mapToCacheEntity);
      return Right(data);
    });
  }
}
