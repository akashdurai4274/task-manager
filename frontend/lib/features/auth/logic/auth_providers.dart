import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/auth/repository/auth_remote_repository.dart';
import '../data/token_storage.dart';
import '../data/dio_provider.dart';
import 'auth_notifier.dart';

final tokenStorageProvider = Provider((ref) => TokenStorage());

final authRepositoryProvider = Provider(
  (ref) => AuthRemoteRepository(
    ref.read(dioProvider),
    ref.read(tokenStorageProvider),
  ),
);

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(ref.read(authRepositoryProvider)),
);
