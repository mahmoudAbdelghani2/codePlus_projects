import 'package:animooo_app/data/api_constants.dart';
import 'package:animooo_app/data/api_consumer.dart';
import 'package:animooo_app/error/server_exception.dart';
import 'package:animooo_app/prints_maneger.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioServices implements ApiConsumer {
  Dio dio;
  DioServices(this.dio) {
    _initDio();
  }
  void _initDio() {
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
        request: true,
      ),
    );
  }

  @override
  Future<Map<String, dynamic>> delete({
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.delete(
        endpoint,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      var statusCode = response.statusCode!;
      if (statusCode >= 200 && statusCode < 300) {
        return response.data;
      } else {
        throw ServerException(
          message: response.data['message'] ?? '',
          data: response.data,
        );
      }
    } catch (e) {
      throw _handleException(e as DioException);
    }
  }

  @override
  Future<Map<String, dynamic>> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
    try {
      // final processedBody = await _handleBodyData(body);
      final response = await dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      var statusCode = response.statusCode!;
      if (statusCode >= 200 && statusCode < 300) {
        return response.data;
      } else {
        throw ServerException(
          message: response.data['message'] ?? '',
          data: response.data,
        );
      }
    } catch (e) {
      throw _handleException(e as DioException);
    }
  }

  @override
  Future<Map<String, dynamic>> patch({
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.patch(
        endpoint,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      var statusCode = response.statusCode!;
      if (statusCode >= 200 && statusCode < 300) {
        return response.data;
      } else {
        throw ServerException(
          message: response.data['message'] ?? '',
          data: response.data,
        );
      }
    } catch (e) {
      throw _handleException(e as DioException);
    }
  }

  @override
  Future<Map<String, dynamic>> post({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.post(
        endpoint,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      var statusCode = response.statusCode!;
      if (statusCode >= 200 && statusCode < 300) {
        return response.data;
      } else {
        throw ServerException(
          message: response.data['message'] ?? '',
          data: response.data,
        );
      }
    } catch (e) {
      throw _handleException(e as DioException);
    }
  }

  @override
  Future<Map<String, dynamic>> put({
    required String endpoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.put(
        endpoint,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      var statusCode = response.statusCode!;
      if (statusCode >= 200 && statusCode < 300) {
        return response.data;
      } else {
        throw ServerException(
          message: response.data['message'] ?? '',
          data: response.data,
        );
      }
    } catch (e) {
      throw _handleException(e as DioException);
    }
  }

  ServerException _handleException(DioException e) {
    PrintsManager.printError('DioException: ${e.toString()}');
    switch (e.type) {
      case DioExceptionType.badResponse:
        return ServerException(
          message:
              _extractErrorMessage(e.response?.data) ?? 'An error occurred',
          data: e.response?.data is Map<String, dynamic>
              ? e.response?.data
              : null,
          statusCode: e.response?.statusCode,
        );
      case DioExceptionType.connectionTimeout:
        return ServerException(
          message: 'Connection timeout',
          data: {'error': e.message, 'type': "Connection Timeout"},
        );
      case DioExceptionType.sendTimeout:
        return ServerException(
          message: 'Send timeout',
          data: {'error': e.message, 'type': "Send Timeout"},
        );
      case DioExceptionType.receiveTimeout:
        return ServerException(
          message: 'Receive timeout',
          data: {'error': e.message, 'type': "Receive timeout"},
        );
      case DioExceptionType.badCertificate:
        return ServerException(
          message: 'Bad certificate',
          data: {'error': e.message, 'type': "Bad certificate"},
        );
      case DioExceptionType.cancel:
        return ServerException(
          message: 'Request cancelled',
          data: {'error': e.message, 'type': "Request cancelled"},
        );
      default:
        return ServerException(
          message: 'An error occurred',
          data: {'error': e.message, 'type': "An error occurred"},
        );
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['error'] != null) {
        if (data['error'] is List && data['error'].isNotEmpty) {
          return data['error'][0].toString();
        }
        return data['error'].toString();
      }
      return data['message']?.toString();
    }
    return null;
  }
}
