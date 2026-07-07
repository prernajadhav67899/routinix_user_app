import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/api_service.dart';
import '../utils/sort_and_filter.dart';

enum ViewState { loading, error, empty, success }

/// Holds all UI state for the user list screen: the raw data, the current
/// search query, and which of the four required states (loading / error /
/// empty / success) should currently be shown.
class UserProvider extends ChangeNotifier {
  UserProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  ViewState _state = ViewState.loading;
  String _errorMessage = '';
  String _searchQuery = '';

  /// All users after the required sort/filter logic task has been applied.
  List<User> _processedUsers = [];

  ViewState get state => _state;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  /// The list actually shown on screen: processed users further narrowed
  /// down by the current search query (name or email).
  List<User> get visibleUsers {
    if (_searchQuery.trim().isEmpty) return _processedUsers;

    final query = _searchQuery.trim().toLowerCase();
    return _processedUsers
        .where((user) =>
            user.name.toLowerCase().contains(query) ||
            user.email.toLowerCase().contains(query))
        .toList();
  }

  Future<void> loadUsers() async {
    _state = ViewState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      final users = await _apiService.fetchUsers();
      _processedUsers = sortAndFilterUsers(users);
      _recomputeState();
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _state = ViewState.error;
      notifyListeners();
    }
  }

  /// Used by pull-to-refresh so the RefreshIndicator has a Future to await.
  Future<void> refresh() => loadUsers();

  void updateSearchQuery(String query) {
    _searchQuery = query;
    _recomputeState();
  }

  void _recomputeState() {
    if (visibleUsers.isEmpty) {
      _state = ViewState.empty;
    } else {
      _state = ViewState.success;
    }
    notifyListeners();
  }
}