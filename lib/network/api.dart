import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/models/article_response.dart' as article_model;
import 'package:news_app/models/source_response.dart' as source_model;

class ApiNetwork {
  static const String _baseUrl = 'newsapi.org';
  static const String _apiKey = 'cb884a91235b477482a68d9badae6a33';

  static Future<List<source_model.Source>> getAllSources(String categoryId) async {
    Uri url = Uri.https(_baseUrl, '/v2/top-headlines/sources', {
      'apiKey': _apiKey,
      'category': categoryId,
    });
    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      source_model.SourceResponse sourceResponse = source_model.SourceResponse.fromJson(json);
      if (sourceResponse.status == 'ok') {
        return sourceResponse.sources ?? [];
      } else {
        throw Exception(sourceResponse.message ?? 'Failed to load sources');
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<List<article_model.Article>> getAllArticles(String sourceId) async {
    Uri url = Uri.https(_baseUrl, '/v2/everything', {
      'apiKey': _apiKey,
      'sources': sourceId,
    });
    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      article_model.ArticleResponse articleResponse = article_model.ArticleResponse.fromJson(json);
      if (articleResponse.status == 'ok') {
        return articleResponse.articles ?? [];
      } else {
        throw Exception(articleResponse.message ?? 'Failed to load articles');
      }
    } catch (e) {
      rethrow;
    }
  }
}
