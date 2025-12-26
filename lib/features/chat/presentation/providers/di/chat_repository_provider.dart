import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/api/api_service.dart';
import '../../../data/repositories/chat_repository.dart';


final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return ChatRepository(apiService);
});