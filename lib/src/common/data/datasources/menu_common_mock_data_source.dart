import '../../../authentication/data/models/api_user_model.dart';
import '../../domain/entities/menu/static_page_type_enum.dart';
import '../../domain/usecases/menu/send_contact_us_message_use_case.dart';
import 'menu_common_data_source.dart';

// @Injectable(as: MenuCommonDataSource)
class MenuCommonMockDataSource implements MenuCommonDataSource {
  static const Duration _delay = Duration(milliseconds: 400);

  bool _notificationsEnabled = true;

  @override
  Future<String> getStaticPageData(StaticPageTypeEnum type) async {
    await Future<void>.delayed(_delay);
    switch (type) {
      case StaticPageTypeEnum.aboutUs:
        return '<p>Mock about us content.</p>';
      case StaticPageTypeEnum.termsAndConditions:
        return '<p>Mock terms and conditions content.</p>';
      case StaticPageTypeEnum.privacyPolicy:
        return '<p>Mock privacy policy content.</p>';
    }
  }

  @override
  Future<Map<String, dynamic>> getContactUsData() async {
    await Future<void>.delayed(_delay);
    return {
      'email': 'support@mock.app',
      'x_link': 'https://x.com/mock',
      'tiktok_link': 'https://tiktok.com/@mock',
      'instagram_link': 'https://instagram.com/mock',
      'facebook_link': 'https://facebook.com/mock',
      'snapchat_link': 'https://snapchat.com/add/mock',
      'youtube_link': 'https://youtube.com/@mock',
      'app_provider': 'https://apps.apple.com/mock',
      'play_provider': 'https://play.google.com/store/apps/mock',
      'contact_numbers': ['+966500000000', '+966511111111'],
      'whatsapp_number': '+966500000000',
    };
  }

  @override
  Future<void> sendContactUsMessage(SendContactUsMessageParams params) async {
    await Future<void>.delayed(_delay);
  }

  @override
  Future<ApiUserModel> toggleNotificationEnable() async {
    await Future<void>.delayed(_delay);
    _notificationsEnabled = !_notificationsEnabled;
    return const ApiUserModel(
      id: 1,
      name: 'Mock User',
      mobile: '500000000',
      avatar: null,
      isVerified: true,
    );
  }
}
