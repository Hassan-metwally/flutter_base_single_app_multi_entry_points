import '../../domain/usecases/client_update_profile_use_case.dart';
import 'client_more_datasource.dart';

// @Injectable(as: ClientMoreDatasource)
class ClientMoreMockDatasource extends ClientMoreDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  Map<String, dynamic> _mockUser({String name = 'Mock Client'}) => {
        'id': 1,
        'name': name,
        'phone': '500000000',
        'avatar': null,
        'is_verified': true,
        'is_active': true,
      };

  Map<String, dynamic> _response({String name = 'Mock Client'}) => {
        'message': 'Success',
        'data': {'user': _mockUser(name: name)},
      };

  @override
  Future<dynamic> getClientData() async {
    await Future<void>.delayed(_delay);
    return _response();
  }

  @override
  Future<dynamic> updateClientData(ClientUpdateProfileParams params) async {
    await Future<void>.delayed(_delay);
    return _response(name: params.name);
  }
}
