import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/client_provider.dart';
import '../../../core/services/fcm_service.dart';

class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final UserProfile? profile;
  final String? error;

  const AuthState({
    this.isLoading = true,
    this.isAuthenticated = false,
    this.profile,
    this.error,
  });

  bool get needsOnboarding => isAuthenticated && profile == null;

  bool get isAdmin => profile?.role == 'admin';

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    UserProfile? profile,
    bool clearProfile = false,
    String? error,
    bool clearError = false,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      profile: clearProfile ? null : (profile ?? this.profile),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final Client _client;
  late final VoidCallback _authListener;

  AuthNotifier(this._client) : super(const AuthState()) {
    _authListener = () {
      refresh();
    };
    _client.auth.authInfoListenable.addListener(_authListener);
    refresh();
  }

  Future<void> refresh() async {
    final authed = _client.auth.isAuthenticated;
    if (!authed) {
      state = const AuthState(
        isLoading: false,
        isAuthenticated: false,
        profile: null,
      );
      return;
    }

    state = state.copyWith(isLoading: true, isAuthenticated: true, clearError: true);
    try {
      final profile = await _client.auth.getCurrentUser();
      state = AuthState(
        isLoading: false,
        isAuthenticated: true,
        profile: profile,
      );
      if (profile != null) {
        await FcmService.syncDeviceToken(_client);
      }
    } catch (e) {
      state = AuthState(
        isLoading: false,
        isAuthenticated: true,
        profile: state.profile,
        error: e.toString(),
      );
    }
  }

  void setProfile(UserProfile profile) {
    state = AuthState(
      isLoading: false,
      isAuthenticated: true,
      profile: profile,
    );
  }

  Future<void> signOut() async {
    try {
      await _client.auth.logout();
    } catch (_) {}
    try {
      await _client.auth.signOutDevice();
    } catch (_) {}
    state = const AuthState(
      isLoading: false,
      isAuthenticated: false,
      profile: null,
    );
  }

  @override
  void dispose() {
    _client.auth.authInfoListenable.removeListener(_authListener);
    super.dispose();
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final client = ref.watch(clientProvider);
  return AuthNotifier(client);
});

/// Active college selector persisted locally and defaulted from the student's profile.
class SelectedCollegeNotifier extends StateNotifier<College?> {
  static const _prefKey = 'selected_college_id';
  final Client _client;
  final Ref _ref;

  SelectedCollegeNotifier(this._client, this._ref) : super(null) {
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedId = prefs.getInt(_prefKey);
      final colleges = await _client.college.getColleges();
      if (colleges.isEmpty) return;

      final profileCollegeId = _ref.read(authStateProvider).profile?.collegeId;
      final targetId = savedId ?? profileCollegeId;
      if (targetId != null) {
        final match = colleges.where((c) => c.id == targetId).firstOrNull;
        if (match != null) {
          state = match;
          return;
        }
      }
      state = colleges.first;
    } catch (_) {}
  }

  Future<void> selectCollege(College? college) async {
    state = college;
    final prefs = await SharedPreferences.getInstance();
    if (college?.id != null) {
      await prefs.setInt(_prefKey, college!.id!);
    } else {
      await prefs.remove(_prefKey);
    }
  }
}

final selectedCollegeProvider =
    StateNotifierProvider<SelectedCollegeNotifier, College?>((ref) {
      final client = ref.watch(clientProvider);
      return SelectedCollegeNotifier(client, ref);
    });
