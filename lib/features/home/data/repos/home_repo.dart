import 'package:vcareapp/core/networking/api_error_handler.dart';
import 'package:vcareapp/core/networking/api_result.dart';
import 'package:vcareapp/features/home/data/apis/home_api_service.dart';
import 'package:vcareapp/features/home/data/models/specializations_response_model.dart';

class HomeRepo {
  final HomeApiService _homeApiService;

  HomeRepo(this._homeApiService);

  Future<ApiResult<SpecializationsResponseModel>>
  getSpecializationsData() async {
    try {
      final response = await _homeApiService.getSpecializationsData();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
