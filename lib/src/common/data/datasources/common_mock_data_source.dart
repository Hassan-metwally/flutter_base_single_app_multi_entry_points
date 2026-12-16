import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../models/api_city_model.dart';
import '../models/api_common_model.dart';
import 'common_data_source.dart';

// @Injectable(as: CommonDataSource)
class CommonMockDataSource implements CommonDataSource {
  static const Duration _delay = Duration(milliseconds: 400);

  @override
  Future<Unit> changeLanguage(AppLanguageEnum lang) async {
    await Future<void>.delayed(_delay);
    return unit;
  }

  @override
  Future<List<ApiCityModel>> getCities() async {
    await Future<void>.delayed(_delay);
    return [
      ApiCityModel(id: 1, name: 'Riyadh'),
      ApiCityModel(id: 2, name: 'Jeddah'),
      ApiCityModel(id: 3, name: 'Dammam'),
    ];
  }

  @override
  Future<List<ApiCommonModel>> getServices() async {
    await Future<void>.delayed(_delay);
    return [
      ApiCommonModel(id: 1, name: 'Delivery'),
      ApiCommonModel(id: 2, name: 'Pickup'),
      ApiCommonModel(id: 3, name: 'Express'),
    ];
  }

  @override
  Future<List<ApiCommonModel>> getBanks() async {
    await Future<void>.delayed(_delay);
    return [
      ApiCommonModel(id: 1, name: 'Al Rajhi Bank'),
      ApiCommonModel(id: 2, name: 'Saudi National Bank'),
      ApiCommonModel(id: 3, name: 'Riyad Bank'),
    ];
  }
}
