import '../../domain/usecases/provider_update_profile_use_case.dart';
import 'provider_more_datasource.dart';

// @Injectable(as: ProviderMoreDatasource)
class ProviderMoreMockDatasource extends ProviderMoreDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  Map<String, dynamic> _mockUser({String name = 'Mock Provider'}) => {
        'id': 1,
        'name': name,
        'mobile': '500000000',
        'avatar': null,
        'is_verified': true,
        'is_active': true,
      };

  Map<String, dynamic> _response({String name = 'Mock Provider'}) => {
        'message': 'Success',
        'data': {'user': _mockUser(name: name)},
      };

  @override
  Future<dynamic> getUserData() async {
    await Future<void>.delayed(_delay);
    return _response();
  }

  @override
  Future<dynamic> updateUserData(ProviderUpdateProfileParams params) async {
    await Future<void>.delayed(_delay);
    return _response(name: params.name);
  }
}
