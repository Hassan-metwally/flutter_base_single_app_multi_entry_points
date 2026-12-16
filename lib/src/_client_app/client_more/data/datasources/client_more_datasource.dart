import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../domain/usecases/client_update_profile_use_case.dart';

abstract class ClientMoreDatasource {
  Future<dynamic> getClientData();
  Future<dynamic> updateClientData(ClientUpdateProfileParams params);
}

@Injectable(as: ClientMoreDatasource)
class ClientMoreDatasourceImpl extends ClientMoreDatasource {
  final DioHelper _apiHelper;

  ClientMoreDatasourceImpl(this._apiHelper);

  @override
  Future<dynamic> getClientData() async {
    return await _apiHelper.get(url: ApiConstants.addToApiUrlPath("profile"));
  }

  @override
  Future<dynamic> updateClientData(ClientUpdateProfileParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("profile"), body: params.toMap);
  }
}
