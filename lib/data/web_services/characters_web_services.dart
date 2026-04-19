import 'dart:developer';

import '../../constants/strings.dart';
import 'package:dio/dio.dart';

class CharactersWebServices {
  late Dio dio;

  CharactersWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    );

    dio = Dio(options);
  }

  Future<List<dynamic>> getAllCharacters() async {
    try {
      Response response = await dio.get("Characters");
      return response.data;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}

class QuotesWebServices {
  late Dio dio;

  QuotesWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: quoteUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    );
    dio = Dio(options);
  }

  Future<List<dynamic>> getCharactersQuotes(String name) async {
    try {
      Response response = await dio.get(name);
      return response.data;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}
