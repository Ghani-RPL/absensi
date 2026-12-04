import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/article.dart';

class NewsService {
  // Mengambil API key secara aman dari file .env
  String get _apiKey => dotenv.env['NEWS_API_KEY'] ?? '';

  // Mengambil headline berdasarkan kategori.
  Future<List<Article>> fetchTopHeadlines({String category = 'general'}) async {
    final uri = Uri.https('newsapi.org', '/v2/top-headlines', {
      'country': 'us',
      'category': category,
      'pageSize': '20',
    });

    return _getArticles(uri);
  }

  // Mencari artikel berdasarkan kata kunci.
  Future<List<Article>> searchArticles({required String query}) async {
    final uri = Uri.https('newsapi.org', '/v2/everything', {
      'q': query,
      'pageSize': '20',
      'sortBy': 'publishedAt',

      // Aktifkan baris ini untuk membatasi ke media Indonesia:
      'domains': 'kompas.com,detik.com,tempo.co,antaranews.com',
    });

    return _getArticles(uri);
  }

  // Kode request digunakan bersama oleh kedua fungsi di atas.
  Future<List<Article>> _getArticles(Uri uri) async {
    if (_apiKey.isEmpty) {
      throw Exception('NEWS_API_KEY belum diatur di file .env.');
    }

    late http.Response response;

    try {
      response = await http
          .get(uri, headers: {'X-Api-Key': _apiKey})
          .timeout(const Duration(seconds: 20));
    } on TimeoutException {
      throw Exception('Koneksi terlalu lama. Silakan coba lagi.');
    } on http.ClientException {
      throw Exception('Tidak dapat terhubung. Periksa internet.');
    }

    if (response.statusCode != 200) {
      switch (response.statusCode) {
        case 401:
          throw Exception('API key salah atau tidak valid.');
        case 403:
          throw Exception('Akses ditolak. Periksa paket akun API.');
        case 429:
          throw Exception('Batas request tercapai. Tunggu dahulu.');
        default:
          throw Exception(
            'Gagal mengambil berita. HTTP ${response.statusCode}',
          );
      }
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    if (data['status'] != 'ok') {
      throw Exception(data['message'] ?? 'Gagal mengambil berita.');
    }

    final List<dynamic> articlesJson = data['articles'] ?? [];

    return articlesJson.map((json) {
      return Article.fromJson(json as Map<String, dynamic>);
    }).toList();
  }
}