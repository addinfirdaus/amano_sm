import 'package:dio/dio.dart';
import '../constans/api.dart';

class ApiService {

  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout:
      const Duration(seconds: 30),
      receiveTimeout:
      const Duration(seconds: 30),
    ),
  );

  Future<Map<String, dynamic>> post(
      Map<String, dynamic> body) async {

    try {

      final response = await _dio.post(
        ApiConst.baseUrl,
        data: body,
      );

      return Map<String, dynamic>.from(
        response.data,
      );

    } catch (e) {

      return {
        "success": false,
        "message": e.toString()
      };

    }
  }
}