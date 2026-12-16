import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/entities/norification_entity.dart';
import '../../domain/usecases/get_notifications_use_case.dart';
import '../../domain/usecases/read_notification_usecase.dart';
import '../models/api_notification_model.dart';
import 'notification_data_source.dart';

// @Injectable(as: NotificationDataSource)
class NotificationMockDataSource implements NotificationDataSource {
  static const Duration _delay = Duration(milliseconds: 400);

  int _unreadCount = 2;

  @override
  Future<ApiPaginatedData<ApiNotificationModel>> getNotifications(GetNotificationsParams params) async {
    await Future<void>.delayed(_delay);
    final now = DateTime.now();
    final items = [
      ApiNotificationModel(
        id: '1',
        title: 'Wallet charged',
        body: 'Your wallet was charged successfully.',
        isRead: false,
        createdAt: now.subtract(const Duration(minutes: 15)).toIso8601String(),
        notificationType: NotificationType.wallet.json,
        redirectionId: 1,
        type: NotificationType.wallet,
      ),
      ApiNotificationModel(
        id: '2',
        title: 'New chat message',
        body: 'You have a new message from support.',
        isRead: false,
        createdAt: now.subtract(const Duration(hours: 2)).toIso8601String(),
        notificationType: NotificationType.chat.json,
        redirectionId: 10,
        type: NotificationType.chat,
      ),
      ApiNotificationModel(
        id: '3',
        title: 'Order update',
        body: 'Your order status has been updated.',
        isRead: true,
        createdAt: now.subtract(const Duration(days: 1)).toIso8601String(),
        notificationType: NotificationType.serviceOrder.json,
        redirectionId: 1001,
        type: NotificationType.serviceOrder,
      ),
    ];

    return ApiPaginatedData(
      items: items,
      pageInfo: PageInfo(
        currentPage: params.page ?? 1,
        countPerPage: items.length,
        lastPage: 1,
        totalItemsCount: items.length,
        totalPages: items.length,
      ),
    );
  }

  @override
  Future<Unit> markAllNotificationAsRead() async {
    await Future<void>.delayed(_delay);
    _unreadCount = 0;
    return unit;
  }

  @override
  Future<int> getUnreadNotificationsCount() async {
    await Future<void>.delayed(_delay);
    return _unreadCount;
  }

  @override
  Future<Unit> readNotification(ReadNotificationParams params) async {
    await Future<void>.delayed(_delay);
    if (_unreadCount > 0) _unreadCount--;
    return unit;
  }
}
