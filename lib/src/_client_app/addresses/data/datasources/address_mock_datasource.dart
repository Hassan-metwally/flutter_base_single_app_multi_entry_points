import '../../domain/params/address_params.dart';
import '../../domain/usecases/delete_location_use_case.dart';
import '../../domain/usecases/get_addresses_use_case.dart';
import 'address_datasource.dart';

// @Injectable(as: AddressDatasource)
class AddressMockDatasource extends AddressDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  int _nextId = 3;

  final List<Map<String, dynamic>> _addresses = [
    {
      'id': 1,
      'building': 'Building 12',
      'district': 'Al Olaya',
      'lat': '24.7136',
      'lng': '46.6753',
      'address': 'King Fahd Road, Riyadh',
      'city': {'id': 1, 'name': 'Riyadh'},
    },
    {
      'id': 2,
      'building': 'Villa 5',
      'district': 'Al Rawdah',
      'lat': '21.5433',
      'lng': '39.1728',
      'address': 'Prince Sultan Street, Jeddah',
      'city': {'id': 2, 'name': 'Jeddah'},
    },
  ];

  Map<String, dynamic> _addressFromParams(AddressParams params, {required int id}) => {
        'id': id,
        'building': params.building.text,
        'district': params.district.text,
        'lat': params.lat.toString(),
        'lng': params.lng.toString(),
        'address': params.address,
        'city': {'id': 1, 'name': 'Riyadh'},
      };

  @override
  Future<dynamic> addLocation(AddressParams params) async {
    await Future<void>.delayed(_delay);
    final address = _addressFromParams(params, id: _nextId++);
    _addresses.add(address);
    return {
      'message': 'Address added successfully',
      'data': {'address': address},
    };
  }

  @override
  Future<dynamic> deleteLocation(DeleteLocationParams params) async {
    await Future<void>.delayed(_delay);
    _addresses.removeWhere((address) => address['id'] == params.id);
    return {'message': 'Address deleted successfully', 'data': null};
  }

  @override
  Future<dynamic> getAddresses(GetAddressesParams params) async {
    await Future<void>.delayed(_delay);
    return {
      'message': 'Success',
      'data': {
        'data': _addresses,
        'meta': {
          'current_page': params.page,
          'per_page': _addresses.length,
          'last_page': 1,
          'total': _addresses.length,
          'to': _addresses.length,
        },
      },
    };
  }

  @override
  Future<dynamic> updateAdressInAdressList(AddressParams params) async {
    await Future<void>.delayed(_delay);
    final id = params.id ?? 0;
    final index = _addresses.indexWhere((address) => address['id'] == id);
    final address = _addressFromParams(params, id: id);
    if (index >= 0) {
      _addresses[index] = address;
    } else {
      _addresses.add(address);
    }
    return {
      'message': 'Address updated successfully',
      'data': {'address': address},
    };
  }
}
