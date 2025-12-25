import '../../../../core/api/api_service.dart';

class ChatRepository {
  final ApiService api;

  ChatRepository(this.api);

  Future<String> getReceiverMessage() {
    return api.fetchReceiverMessage();
  }
}
