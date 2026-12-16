import '../../../../core/core.dart';
import '../../../chat/data/models/api_chat_message_model.dart';
import '../../../chat/data/models/api_message_author.dart';
import '../../domain/usecases/get_chats_inbox_usecase.dart';
import '../models/api_chats_inbox_model.dart';
import 'chats_inbox_datasource.dart';

// @Injectable(as: ChatsInboxDatasource)
class ChatsInboxMockDatasource extends ChatsInboxDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  static const ApiMessageAuthor _user = ApiMessageAuthor(
    id: 2,
    name: 'Mock Support',
    avatar: '',
    type: 'provider',
  );

  @override
  Future<ApiPaginatedData<ApiChatInboxModel>> getChatsInbox(GetChatLogsParams params) async {
    await Future<void>.delayed(_delay);
    final now = DateTime.now();
    final items = [
      ApiChatInboxModel(
        id: 1,
        type: 'order',
        orderId: '1001',
        unreadCount: 2,
        user: _user,
        messages: const [],
        lastMessageEntity: ApiChatMessageModel(
          id: 1,
          type: 'text',
          messageText: 'Sure, please share more details.',
          messageType: 'text',
          attachments: const [],
          isRead: false,
          author: _user,
          createdAt: now.subtract(const Duration(minutes: 5)),
        ),
      ),
      ApiChatInboxModel(
        id: 2,
        type: 'order',
        orderId: '1002',
        unreadCount: 0,
        user: const ApiMessageAuthor(
          id: 3,
          name: 'Mock Driver',
          avatar: '',
          type: 'provider',
        ),
        messages: const [],
        lastMessageEntity: ApiChatMessageModel(
          id: 2,
          type: 'text',
          messageText: 'Your order is on the way.',
          messageType: 'text',
          attachments: const [],
          isRead: true,
          author: const ApiMessageAuthor(
            id: 3,
            name: 'Mock Driver',
            avatar: '',
            type: 'provider',
          ),
          createdAt: now.subtract(const Duration(hours: 1)),
        ),
      ),
      ApiChatInboxModel(
        id: 3,
        type: 'support',
        orderId: '1003',
        unreadCount: 1,
        user: const ApiMessageAuthor(
          id: 4,
          name: 'Help Desk',
          avatar: '',
          type: 'provider',
        ),
        messages: const [],
        lastMessageEntity: ApiChatMessageModel(
          id: 3,
          type: 'text',
          messageText: 'How can we help you today?',
          messageType: 'text',
          attachments: const [],
          isRead: false,
          author: const ApiMessageAuthor(
            id: 4,
            name: 'Help Desk',
            avatar: '',
            type: 'provider',
          ),
          createdAt: now.subtract(const Duration(days: 1)),
        ),
      ),
    ];

    return ApiPaginatedData(
      items: items,
      pageInfo: PageInfo(
        currentPage: 1,
        countPerPage: items.length,
        lastPage: 1,
        totalItemsCount: items.length,
        totalPages: items.length,
      ),
    );
  }
}
