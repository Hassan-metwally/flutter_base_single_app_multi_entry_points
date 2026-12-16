import '../../domain/entities/chat_information_entity.dart';
import '../../domain/entities/chat_page_input.dart';
import '../../domain/entities/chat_user_type_enum.dart';
import '../../domain/entities/message_auther.dart';
import '../../domain/use_cases/get_chat_messages_use_case.dart';
import '../../domain/use_cases/send_chat_message_use_case.dart';
import '../models/api_chat_message_model.dart';
import '../models/api_message_author.dart';
import 'chat_data_source.dart';

// @Injectable(as: ChatDataSource)
class ChatMockDataSource implements ChatDataSource {
  static const Duration _delay = Duration(milliseconds: 400);

  static const ApiMessageAuthor _currentUser = ApiMessageAuthor(
    id: 1,
    name: 'Mock Me',
    avatar: '',
    type: 'client',
  );

  static const ApiMessageAuthor _otherUser = ApiMessageAuthor(
    id: 2,
    name: 'Mock Support',
    avatar: '',
    type: 'provider',
  );

  int _nextMessageId = 100;

  @override
  Future<IChatDetailsEntity> getChatInformation(IChatPageInput params) async {
    await Future<void>.delayed(_delay);
    return ClientChatDetailsEntity(
      id: params.chatId ?? params.orderId,
      currentUser: MessageAuthor(
        id: _currentUser.id ?? 0,
        name: _currentUser.name ?? '',
        avatar: _currentUser.avatar ?? '',
        type: ChatUserTypeEnum.fromJson(_currentUser.type),
      ),
      otherUser: MessageAuthor(
        id: _otherUser.id ?? 0,
        name: _otherUser.name ?? '',
        avatar: _otherUser.avatar ?? '',
        type: ChatUserTypeEnum.fromJson(_otherUser.type),
      ),
    );
  }

  @override
  Future<List<ApiChatMessageModel>> getMessages(GetChatMessagesParams params) async {
    await Future<void>.delayed(_delay);
    final now = DateTime.now();
    return [
      ApiChatMessageModel(
        id: 1,
        type: 'text',
        messageText: 'Hello! How can I help you?',
        messageType: 'text',
        attachments: const [],
        isRead: true,
        author: _otherUser,
        createdAt: now.subtract(const Duration(minutes: 10)),
      ),
      ApiChatMessageModel(
        id: 2,
        type: 'text',
        messageText: 'I have a question about my order.',
        messageType: 'text',
        attachments: const [],
        isRead: true,
        author: _currentUser,
        createdAt: now.subtract(const Duration(minutes: 8)),
      ),
      ApiChatMessageModel(
        id: 3,
        type: 'text',
        messageText: 'Sure, please share more details.',
        messageType: 'text',
        attachments: const [],
        isRead: false,
        author: _otherUser,
        createdAt: now.subtract(const Duration(minutes: 5)),
      ),
    ];
  }

  @override
  Future<ApiChatMessageModel> sendMessage(SendChatMessageParams params) async {
    await Future<void>.delayed(_delay);
    _nextMessageId++;
    return ApiChatMessageModel(
      id: _nextMessageId,
      type: params.messageType.jsonValue,
      messageText: params.message,
      messageType: params.messageType.jsonValue,
      attachments: params.media,
      isRead: false,
      author: _currentUser,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<void> setMessagesAsRead(int orderId) async {
    await Future<void>.delayed(_delay);
  }
}
