import '../../../../core/core.dart';
import '../../../authentication/data/models/api_user_model.dart';
import '../../domain/usecases/add_rate_usecase.dart';
import '../../domain/usecases/get_ratings_usecase.dart';
import '../models/api_rate_model.dart';
import 'rating_datasource.dart';

// @Injectable(as: RatingDatasource)
class RatingMockDatasource extends RatingDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  @override
  Future<String> addRate(UpsertRateParams params) async {
    await Future<void>.delayed(_delay);
    return 'Rate added successfully';
  }

  @override
  Future<ApiPaginatedData<ApiRateModel>> getRating(GetRatingsParams params) async {
    await Future<void>.delayed(_delay);
    final items = [
      ApiRateModel(
        id: 1,
        rate: 5,
        comment: 'Excellent service!',
        user: const ApiUserModel(
          id: 1,
          name: 'Mock User',
          mobile: '500000000',
          avatar: null,
          isVerified: true,
        ),
      ),
      ApiRateModel(
        id: 2,
        rate: 4,
        comment: 'Good experience overall.',
        user: const ApiUserModel(
          id: 2,
          name: 'Sara Ali',
          mobile: '511111111',
          avatar: null,
          isVerified: true,
        ),
      ),
      ApiRateModel(
        id: 3,
        rate: 3,
        comment: 'Average, could be better.',
        user: const ApiUserModel(
          id: 3,
          name: 'Ahmed Hassan',
          mobile: '522222222',
          avatar: null,
          isVerified: false,
        ),
      ),
    ];

    return ApiPaginatedData(
      items: items,
      pageInfo: PageInfo(
        currentPage: params.page,
        countPerPage: items.length,
        lastPage: 1,
        totalItemsCount: items.length,
        totalPages: items.length,
      ),
    );
  }
}
