import 'package:dio/dio.dart';

import 'api_response.dart';
import 'end_points.dart';

class NewsAPIHelper extends APIHelper {
  @override
  Dio dio =
      Dio(
          BaseOptions(
            baseUrl: EndPoints.baseURL,
            connectTimeout: const Duration(seconds: 10),
            sendTimeout: const Duration(minutes: 5),
            receiveTimeout: const Duration(seconds: 10),
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              var apiKey = '836086f05b344448a16dd41ee51c6320';
              options.queryParameters.addAll({'apiKey': apiKey});
              return handler.next(options);
            },
            onError: (error, handler) async {
              return handler.next(error);
            },
            onResponse: (response, handler) {
              return handler.next(response);
            },
          ),
        );
}

class WeatherAPIHelper extends APIHelper {
  @override
  Dio dio =
      Dio(
          BaseOptions(
            baseUrl: EndPoints.weatherBaseURL,
            connectTimeout: const Duration(seconds: 10),
            sendTimeout: const Duration(minutes: 5),
            receiveTimeout: const Duration(seconds: 10),
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              var appId = '39ef56aa87e0f9d833e66cd9111de959';
              options.queryParameters.addAll({'appid': appId});
              return handler.next(options);
            },
            onError: (error, handler) async {
              return handler.next(error);
            },
            onResponse: (response, handler) {
              return handler.next(response);
            },
          ),
        );
}

abstract class APIHelper {
  abstract Dio dio;

  Future<ApiResponse> getRequest({
    required String endPoint,
    Map<String, dynamic>? queryParams,
    bool isFormData = true,
    bool isAuthorized = true,
  }) async {
    try {
      var response = await dio.get(endPoint, queryParameters: queryParams);
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> postRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    bool isFormData = true,
    bool isAuthorized = true,
  }) async {
    try {
      var response = await dio.post(
        endPoint,
        data: data == null
            ? null
            : isFormData
            ? FormData.fromMap(data)
            : data,
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> putRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    bool isFormData = true,
    bool isAuthorized = true,
  }) async {
    try {
      var response = await dio.put(
        endPoint,
        data: data == null
            ? null
            : isFormData
            ? FormData.fromMap(data)
            : data,
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> deleteRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    bool isFormData = true,
    bool isAuthorized = true,
  }) async {
    try {
      var response = await dio.delete(
        endPoint,
        data: data == null
            ? null
            : isFormData
            ? FormData.fromMap(data)
            : data,
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }
}
