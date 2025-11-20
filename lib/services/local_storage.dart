import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/post.dart';

class LocalStorage {
  static const boxName = 'postsBox';

  static Future<void> init() async {
    await Hive.initFlutter();
  }

  static Future<void> savePosts(List<Post> posts) async {
    final box = await Hive.openBox(boxName);
    final jsonList = posts.map((p) => p.toJson()).toList();
    await box.put('posts', jsonEncode(jsonList));
    await box.close();
  }

  static Future<List<Post>> loadPosts() async {
    final box = await Hive.openBox(boxName);
    final raw = box.get('posts');
    await box.close();
    if (raw == null) return [];
    final List data = jsonDecode(raw as String) as List;
    return data.map((e) => Post.fromJson(e)).toList();
  }
}
