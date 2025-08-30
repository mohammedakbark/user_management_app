import 'package:dio/dio.dart';
import 'package:zilmoney/models/response_model.dart';
import 'package:zilmoney/utils/constants.dart';

class DioProvider {
  static Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseURL));

static  Future<ResponseModel?> getMethod(
    String path, {
    Object? body,
    Map<String, dynamic>? header,
  }) async {
    try {
      final response = await _dio.get(
      path,
      data: body,
      options: Options(headers: header),
    );

    if (response.statusCode == 200) {
      return ResponseModel(data: response.data);
    } else {
      return null;
    }
    } catch (e) {
       return null;
    }
  }


 static Future<ResponseModel?> postMethod(
    String path, {
    Object? body,
    Map<String, dynamic>? header,
  }) async {
    final response = await _dio.post(
      path,
      data: body,
      options: Options(headers: header),
    );

    if (response.statusCode == 200) {
      return ResponseModel(data: response.data);
    } else {
      return null;
    }
  }
}
