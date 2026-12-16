import '../../../../../core/core.dart';
import '../../../../common/domain/entities/users/client_entity.dart';
import '../usecases/client_update_profile_use_case.dart';

abstract class ClientMoreRepository {
  DomainServiceType<ClientEntity> getClientData();
  DomainServiceType<ClientEntity> updateClientData(ClientUpdateProfileParams params);
}
