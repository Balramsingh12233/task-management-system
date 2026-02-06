import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_repository.dart';

final authStateProvider = StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider), ref);
});

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _repository;
  final Ref _ref;

  AuthNotifier(this._repository, this._ref) : super(const AsyncData(null));

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.login(email, password);
      _ref.invalidate(isLoggedInProvider);
    });
  }

  Future<void> register(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.register(email, password);
      // We don't necessarily log in after register, but if we did:
      // _ref.invalidate(isLoggedInProvider); 
    });
  }

  Future<void> logout() async {
    await _repository.logout();
    state = const AsyncData(null);
    _ref.invalidate(isLoggedInProvider);
  }
}

final isLoggedInProvider = FutureProvider<bool>((ref) async {
  final authRepo = ref.read(authRepositoryProvider);
  return authRepo.isLoggedIn();
});
