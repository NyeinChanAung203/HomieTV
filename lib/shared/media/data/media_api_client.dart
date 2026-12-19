import 'dart:io';

import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../core/errors/api_failure.dart';
import 'media_api_endpoints.dart';

final class MediaApiClient {
  MediaApiClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: MediaApiEndpoints.baseUrl,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
              followRedirects: false,
            ),
          );

  final Dio _dio;

  void close() => _dio.close(force: true);

  Future<T> get<T>(
    String path,
    T Function(Map<String, dynamic>) decode, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<Object?>(
        path,
        queryParameters: queryParameters,
      );
      final body = response.data as Map<String, dynamic>;
      if (body['success'] == false) {
        throw const ApiFailure(ApiFailureKind.rejected);
      }
      return decode(body);
    } on DioException catch (error) {
      final kind = switch (error.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout => ApiFailureKind.offline,
        DioExceptionType.unknown when error.error is SocketException =>
          ApiFailureKind.offline,
        DioExceptionType.unknown when error.error is FormatException =>
          ApiFailureKind.malformed,
        _ => ApiFailureKind.http,
      };
      throw ApiFailure(kind, statusCode: error.response?.statusCode);
    } on CheckedFromJsonException {
      throw const ApiFailure(ApiFailureKind.malformed);
    } on MissingRequiredKeysException {
      throw const ApiFailure(ApiFailureKind.malformed);
    } on TypeError {
      throw const ApiFailure(ApiFailureKind.malformed);
    } on FormatException {
      throw const ApiFailure(ApiFailureKind.malformed);
    }
  }
}
