import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  static const _base = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts({int start = 0, int limit = 20}) async {
    final uri = Uri.parse('$_base/posts?_start=$start&_limit=$limit');
    final resp = await http.get(uri).timeout(const Duration(seconds: 15));
    if (resp.statusCode == 200) {
      final List data = jsonDecode(resp.body) as List;
      return data.map((e) => Post.fromJson(e)).toList();
    }
    throw Exception('Failed to load posts: ${resp.statusCode}');
  }
}
