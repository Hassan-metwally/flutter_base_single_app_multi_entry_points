import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../domain/usecases/provider_update_profile_use_case.dart';

abstract class ProviderMoreDatasource {
  Future<dynamic> getUserData();
  Future<dynamic> updateUserData(ProviderUpdateProfileParams params);
}

@Injectable(as: ProviderMoreDatasource)
class ProviderMoreDatasourceImpl extends ProviderMoreDatasource {
  final DioHelper _apiHelper;

  ProviderMoreDatasourceImpl(this._apiHelper);

  @override
  Future<dynamic> getUserData() async {
    return await _apiHelper.get(url: ApiConstants.addToApiUrlPath("profile"));
  }

  @override
  Future<dynamic> updateUserData(ProviderUpdateProfileParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("profile"), body: params.toMap);
  }
}
