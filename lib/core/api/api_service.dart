import 'dart:math';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();
  final Random _random = Random();

  Future<String> fetchReceiverMessage() async {
    final skip = _random.nextInt(300);

    final response = await _dio.get(
      'https://dummyjson.com/comments',
      queryParameters: {
        'limit': 1,
        'skip': skip,
      },
    );

    return response.data['comments'][0]['body'];
  }
}
