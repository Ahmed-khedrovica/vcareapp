import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vcareapp/core/networking/api_error_handler.dart';
import 'package:vcareapp/features/home/data/models/specializations_response_model.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  // Specializations
  const factory HomeState.specializationLoading() = SpecializationLoading;

  const factory HomeState.specializationSuccess(
      SpecializationsResponseModel specializationsResponseModel
      ) = SpecializationSuccess;

  const factory HomeState.specializationError(ErrorHandler errorHandler) =
      SpecializationError;
}
