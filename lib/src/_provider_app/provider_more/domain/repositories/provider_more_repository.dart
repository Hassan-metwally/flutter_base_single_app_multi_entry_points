import '../../../../../core/core.dart';
import '../../../../common/domain/entities/users/provider_entity.dart';
import '../usecases/provider_update_profile_use_case.dart';

abstract class ProviderMoreRepository {
  DomainServiceType<ProviderEntity> getUserData();
  DomainServiceType<ProviderEntity> updateUserData(ProviderUpdateProfileParams params);
}
