import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';
import '../services/local_storage.dart';
import '../utils/network_utils.dart';

class PostProvider extends ChangeNotifier {
  final ApiService apiService;
  List<Post> _posts = [];
  bool _loading = false;
  String? _error;
  bool _isOffline = false;
  int _page = 0;
  final int _limit = 20;

  PostProvider({required this.apiService});

  List<Post> get posts => _posts;
  bool get loading => _loading;
  String? get error => _error;
  bool get isOffline => _isOffline;

  Future<void> init() async {
    await LocalStorage.init();
    await fetchPosts(refresh: true);
  }

  Future<void> fetchPosts({bool refresh = false}) async {
    if (refresh) {
      _page = 0;
      _posts = [];
      _error = null;
    }
    _loading = true;
    notifyListeners();

    final connected = await NetworkUtils.hasConnection();
    if (!connected) {
      _isOffline = true;
      _posts = await LocalStorage.loadPosts();
      _loading = false;
      _error = null;
      notifyListeners();
      return;
    }

    try {
      final newPosts = await apiService.fetchPosts(start: _page * _limit, limit: _limit);
      if (refresh) {
        _posts = newPosts;
      } else {
        _posts.addAll(newPosts);
      }
      await LocalStorage.savePosts(_posts);
      _isOffline = false;
      _error = null;
      _page++;
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
