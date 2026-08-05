import 'package:animooo_app/data/api_constants.dart';
import 'package:animooo_app/data/dio_services.dart';
import 'package:animooo_app/error/server_exception.dart';
import 'package:animooo_app/models/auth_success_response_model.dart';
import 'package:animooo_app/models/failure_model.dart';
import 'package:animooo_app/models/user_model.dart';
import 'package:animooo_app/service/get_it_service.dart';
import 'package:dartz/dartz.dart';

class AuthRepo {
  DioServices dioService = getIt<DioServices>();
  Future<Either<AuthFailureModel, AuthSuccessResponseModel>> signUp(
    UserModel user,
  ) async {
    try {
      final response = await dioService.post(
        endpoint: ApiConstants.signupEndpoint,
        body: user.toFormData(),
      );
      return Right(AuthSuccessResponseModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(AuthFailureModel.fromJson(e.data!));
    } catch (e) {
      return Left(
        AuthFailureModel(
          statusCode: 500,
          error: ['An unexpected error occurred: ${e.toString()}'],
        ),
      );
    }
  }

  Future<Either<AuthFailureModel, AuthSuccessResponseModel>> login(
    UserModel user,
  ) async {
    try {
      final response = await dioService.get(
        endpoint: ApiConstants.loginEndpoint,
        queryParameters: {'email': user.email, 'password': user.password},
      );
      return Right(AuthSuccessResponseModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(AuthFailureModel.fromJson(e.data!));
    } catch (e) {
      return Left(
        AuthFailureModel(
          statusCode: 500,
          error: ['An unexpected error occurred: ${e.toString()}'],
        ),
      );
    }
  }

  Future<Either<AuthFailureModel, AuthSuccessResponseModel>> verifyEmail({
    required String email,
    required String code,
  }) async {
    try {
      final response = await dioService.post(
        endpoint: ApiConstants.otpVerifyEndpoint,
        body: {'email': email, 'code': code},
      );
      return Right(AuthSuccessResponseModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(AuthFailureModel.fromJson(e.data!));
    } catch (e) {
      return Left(
        AuthFailureModel(
          statusCode: 500,
          error: ['An unexpected error occurred: ${e.toString()}'],
        ),
      );
    }
  }
}
