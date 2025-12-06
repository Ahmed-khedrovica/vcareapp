import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:vcareapp/features/home/data/apis/home_api_constants.dart';
import 'package:vcareapp/features/home/data/models/specializations_response_model.dart';

import '../../../../core/networking/api_constants.dart';

part 'home_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class HomeApiService {
  factory HomeApiService(Dio dio) = _HomeApiService;

  @GET(HomeApiConstants.specializationEP)
  Future<SpecializationsResponseModel> getSpecializationsData();
}
