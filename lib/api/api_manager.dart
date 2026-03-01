import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/models/article_response.dart';
import 'package:news_app/models/source_response.dart';

class ApiManager {
  static const String _baseUrl = 'newsapi.org';
  static const String _apiKey = 'cb884a91235b477482a68d9badae6a33';

  static Future<SourceResponse> getSources(String categoryId) async {
    Uri url = Uri.https(_baseUrl, '/v2/top-headlines/sources', {
      'apiKey': _apiKey,
      'category': categoryId,
    });
    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return SourceResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  static Future<ArticleResponse> getNewsBySourceId(
      {String? sourceId, String? query, int page = 1}) async {
    Map<String, dynamic> queryParams = {
      'apiKey': _apiKey,
      'page': '$page',
      'pageSize': '20',
    };
    if (sourceId != null) {
      queryParams['sources'] = sourceId;
    }
    if (query != null) {
      queryParams['q'] = query;
    }

    Uri url = Uri.https(_baseUrl, '/v2/everything', queryParams);
    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return ArticleResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
