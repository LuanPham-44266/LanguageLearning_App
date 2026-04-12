import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AppTranslations {
  static const String _boxKey = 'app_locale';

  static Locale _currentLocale = Locale('vi');

  static Locale get currentLocale => _currentLocale;

  static Future<void> init() async {
    final box = Hive.box("LocalDB");
    final saved = box.get(_boxKey);
    if (saved != null) {
      _currentLocale = Locale(saved.toString());
    }
  }

  static Future<void> setLocale(String langCode) async {
    _currentLocale = Locale(langCode);
    final box = Hive.box("LocalDB");
    await box.put(_boxKey, langCode);
  }

  static String tr(BuildContext context, String key) {
    final locale = Localizations.localeOf(context);
    return _translations[locale.languageCode]?[key] ?? _translations['vi']![key] ?? key;
  }

  static final Map<String, Map<String, String>> _translations = {
    'vi': {
      // === Splash / Init ===
      'app_slogan': 'Sở hữu một ngôn ngữ khác là sở hữu một linh hồn thứ hai',
      'app_tagline': 'Thử trung tâm dạy ngôn ngữ trực tuyến hàng đầu thế giới',
      'get_started': 'Bắt đầu ngay',

      // === Login Page ===
      'login_title': 'Xin chào\nChào mừng\ntrở lại',
      'login_email_hint': 'Nhập email của bạn',
      'login_password_hint': 'Mật khẩu của bạn',
      'login_button': 'Đăng nhập',
      'no_account': 'Chưa có tài khoản? ',
      'register_link': 'Đăng ký',
      'forgot_password': 'Quên mật khẩu? ',
      'reset_link': 'Đặt lại',
      'reset_password_title': 'Đặt lại mật khẩu',
      'reset_password_desc': 'Nhập địa chỉ email, chúng tôi sẽ gửi liên kết đặt lại mật khẩu.',
      'reset_send': 'Gửi',
      'reset_cancel': 'Hủy',
      'reset_sent': 'Email đặt lại mật khẩu đã được gửi! Kiểm tra hộp thư của bạn.',
      'reset_failed': 'Không thể gửi email. Hãy kiểm tra địa chỉ email.',
      'added_to_favorite': 'Đã thêm vào yêu thích',

      // === Register Page ===
      'register_title': 'Xin chào\nĐăng ký',
      'register_username_hint': 'Chọn tên người dùng',
      'register_email_hint': 'Nhập email của bạn',
      'register_password_hint': 'Nhập mật khẩu',
      'register_button': 'Đăng ký',
      'have_account': 'Đã có tài khoản? ',
      'login_link': 'Đăng nhập',

      // === Init Language Page ===
      'init_title': 'Học Tiếng Anh',
      'init_subtitle': 'Không ngại khó',
      'init_lang_name': 'Tiếng Anh',
      'init_lang_level': 'Dành cho người mới bắt đầu',
      'init_start_hint': 'Nhấn để bắt đầu học',

      // === Profile Page ===
      'profile_greeting': 'Xin chào',
      'profile_greeting_user': 'bạn',
      'profile_learning': 'Học Tiếng Anh',
      'profile_tagline': 'Học tiếng Anh dành cho người mới bắt đầu',
      'grid_read': 'Đọc',
      'grid_listen': 'Nghe',
      'grid_speak': 'Nói',
      'grid_write': 'Viết',
      'grid_read_desc': 'Đặt món ăn, mô tả con người',
      'grid_listen_desc': 'Tự giới thiệu, gọi đồ ăn và thức uống',
      'grid_speak_desc': 'Nói về các nước, xin chỉ đường',
      'grid_write_desc': 'Mô tả đồ vật, nói về hàng xóm',

      // === Reading Page ===
      'reading_title': 'Đọc',
      'advanced_lessons': 'Bài học nâng cao',

      // === Listening Page ===
      'listening_title': 'Nghe',
      'loading': 'Đang tải...',
      'basic_conversations': 'Hội thoại cơ bản',
      'daily_greetings': 'Chào hỏi hàng ngày',
      'shopping_phrases': 'Câu nói khi mua sắm',
      'restaurant_english': 'Tiếng Anh nhà hàng',
      'travel_english': 'Tiếng Anh du lịch',
      'business_calls': 'Gọi điện công việc',

      // === Speaking Page ===
      'speaking_title': 'Nói',
      'basic_greetings': 'Chào hỏi cơ bản',
      'introductions': 'Tự giới thiệu',
      'everyday_conversations': 'Hội thoại hàng ngày',
      'phone_calls': 'Gọi điện thoại',
      'shopping': 'Mua sắm',
      'restaurant': 'Nhà hàng',
      'travel': 'Du lịch',
      'business': 'Kinh doanh',
      'no_speaking_lessons': 'Không có bài học nói nào',

      // === Writing Page ===
      'writing_title': 'Viết',
      'writing_practice': 'Luyện kỹ năng viết bằng cách vẽ bên dưới',
      'clear': 'Xóa',

      // === Learning Screen ===
      'listen': 'Nghe',
      'previous': 'Quay lại',
      'next': 'Tiếp theo',
      'practice': 'Luyện tập',
      'no_content': 'Không có nội dung',
      'go_back': 'Quay về',

      // === Quiz ===
      'quiz_no_available': 'Không có bài quiz cho chủ đề này',
      'incorrect': 'Sai rồi',
      'correct_answer': 'Đáp án đúng',
      'got_it': 'Hiểu rồi',
      'awesome': 'Tuyệt vời!',
      'continue_btn': 'TIẾP TỤC',

      // === Translator ===
      'translate_title': 'DỊCH SANG NGÔN NGỮ BẠN MUỐN',
      'enter_text': 'Nhập văn bản cần dịch',
      'listening_status': 'Đang nghe...',

      // === Change Password ===
      'change_password_title': 'Đổi mật khẩu',
      'enter_current_password': 'Nhập mật khẩu hiện tại',
      'current_password': 'Mật khẩu hiện tại',
      'type_old_password': 'Nhập mật khẩu cũ',
      'set_new_password': 'Đặt mật khẩu mới',
      'new_password': 'Mật khẩu mới',
      'confirm_new_password': 'Xác nhận mật khẩu mới',
      'password_at_least': 'Mật khẩu phải có ít nhất 6 ký tự',
      'passwords_do_not_match': 'Mật khẩu không khớp',
      'passwords_match': 'Mật khẩu không trùng nhau',
      'update_password': 'Cập nhật mật khẩu',
      'password_changed': 'Đổi mật khẩu thành công!',
      'enter_new_password': 'Nhập mật khẩu mới',
      'enter_confirm_password': 'Nhập xác nhận mật khẩu',
      'password_secured': 'Mật khẩu của bạn được bảo mật bằng Firebase Authentication.',

      // === Image / Profile Upload ===
      'avatar_updated': 'Đã cập nhật ảnh đại diện!',
      'choose_gallery': 'Chọn từ thư viện',
      'take_photo': 'Chụp ảnh',
      'enter_name': 'Vui lòng nhập tên',
      'profile_updated': 'Cập nhật hồ sơ thành công!',
      'profile_update_failed': 'Cập nhật hồ sơ thất bại: \$e',
      'photo': 'Ảnh',
      'reset': 'Đặt lại',

      // === Vocabulary Categories ===
      'vocabulary': 'Từ vựng',
      'phrases': 'Cụm từ và biểu thức',
      'grammar': 'Ngữ pháp',
      'dialogues': 'Đối thoại và hội thoại',
      'cultural_insights': 'Hiểu biết văn hóa',

      // === Admin ===
      'admin_dashboard': 'Bảng quản trị',
      'admin_users': 'Quản lý người dùng',
      'admin_reading': 'Quản lý bài đọc',
      'admin_listening': 'Quản lý bài nghe',
      'admin_speaking': 'Quản lý bài nói',

      // === Validation ===
      'email_required': 'Vui lòng nhập email',
      'email_invalid': 'Email không hợp lệ',
      'password_required': 'Vui lòng nhập mật khẩu',
      'password_short': 'Mật khẩu phải có ít nhất 6 ký tự',
      'name_required': 'Vui lòng nhập tên',
    },
    'en': {
      // === Splash / Init ===
      'app_slogan': 'To have another language is to possess a second soul',
      'app_tagline': 'Try the world\'s leading online language tutorial center',
      'get_started': 'Get started',

      // === Login Page ===
      'login_title': 'Hi user\nWelcome\nback',
      'login_email_hint': 'Enter your email id',
      'login_password_hint': 'Your Password',
      'login_button': 'Log In',
      'no_account': 'Don\'t have an account? ',
      'register_link': 'Register',
      'forgot_password': 'Forgot password? ',
      'reset_link': 'Reset it',
      'reset_password_title': 'Reset Password',
      'reset_password_desc': 'Enter your email address and we\'ll send you a link to reset your password.',
      'reset_send': 'Send',
      'reset_cancel': 'Cancel',
      'reset_sent': 'Password reset email sent! Check your inbox.',
      'reset_failed': 'Failed to send reset email. Check the email address.',
      'added_to_favorite': 'Added to favorite',

      // === Register Page ===
      'register_title': 'Hi user \nRegister',
      'register_username_hint': 'Pick an username',
      'register_email_hint': 'Enter your email id',
      'register_password_hint': 'Enter a password',
      'register_button': 'Sign up',
      'have_account': 'Already have an account? ',
      'login_link': 'Login',

      // === Init Language Page ===
      'init_title': 'Learn English',
      'init_subtitle': 'No fear of difficulty',
      'init_lang_name': 'English',
      'init_lang_level': 'For beginner',
      'init_start_hint': 'Tap to start learning',

      // === Profile Page ===
      'profile_greeting': 'Hello',
      'profile_greeting_user': '',
      'profile_learning': 'English Learning',
      'profile_tagline': 'Learning English for beginners',
      'grid_read': 'Reading',
      'grid_listen': 'Listening',
      'grid_speak': 'Speaking',
      'grid_write': 'Writing',
      'grid_read_desc': 'Order food, describe people',
      'grid_listen_desc': 'Introduce yourself, order food and drink',
      'grid_speak_desc': 'Talk about countries, ask for directions',
      'grid_write_desc': 'Describe belongings, talk about neighbours',

      // === Reading Page ===
      'reading_title': 'Reading',
      'advanced_lessons': 'Advanced Lessons',

      // === Listening Page ===
      'listening_title': 'Listening',
      'loading': 'Loading...',
      'basic_conversations': 'Basic Conversations',
      'daily_greetings': 'Daily Greetings',
      'shopping_phrases': 'Shopping Phrases',
      'restaurant_english': 'Restaurant English',
      'travel_english': 'Travel English',
      'business_calls': 'Business Calls',

      // === Speaking Page ===
      'speaking_title': 'Speaking',
      'basic_greetings': 'Basic Greetings',
      'introductions': 'Introductions',
      'everyday_conversations': 'Everyday Conversations',
      'phone_calls': 'Phone Calls',
      'shopping': 'Shopping',
      'restaurant': 'Restaurant',
      'travel': 'Travel',
      'business': 'Business',
      'no_speaking_lessons': 'No speaking lessons available',

      // === Writing Page ===
      'writing_title': 'Writing',
      'writing_practice': 'Practice your writing skills by drawing below',
      'clear': 'Clear',

      // === Learning Screen ===
      'listen': 'Listen',
      'previous': 'Previous',
      'next': 'Next',
      'practice': 'Practice',
      'no_content': 'No content available',
      'go_back': 'Go Back',

      // === Quiz ===
      'quiz_no_available': 'No quiz available for this topic',
      'incorrect': 'Incorrect',
      'correct_answer': 'Correct Answer',
      'got_it': 'Got it',
      'awesome': 'Awesome!',
      'continue_btn': 'CONTINUE',

      // === Translator ===
      'translate_title': 'TRANSLATE TO LANGUAGE OF YOUR PREFERRED CHOICE',
      'enter_text': 'Enter text to be translated',
      'listening_status': 'Listening...',

      // === Change Password ===
      'change_password_title': 'Change Password',
      'enter_current_password': 'Enter your current password',
      'current_password': 'Current Password',
      'type_old_password': 'Type your old password',
      'set_new_password': 'Set a new password',
      'new_password': 'New Password',
      'confirm_new_password': 'Confirm new password',
      'password_at_least': 'Password must be at least 6 characters',
      'passwords_do_not_match': 'Passwords do not match',
      'passwords_match': 'Passwords do not match',
      'update_password': 'Update Password',
      'password_changed': 'Password changed successfully!',
      'enter_new_password': 'Please enter a new password',
      'enter_confirm_password': 'Please confirm your password',
      'password_secured': 'Your password is secured with Firebase Authentication.',

      // === Image / Profile Upload ===
      'avatar_updated': 'Avatar updated!',
      'choose_gallery': 'Choose from Gallery',
      'take_photo': 'Take a Photo',
      'enter_name': 'Please enter a name',
      'profile_updated': 'Profile updated successfully!',
      'profile_update_failed': 'Failed to update profile: \$e',
      'photo': 'Photo',
      'reset': 'Reset',

      // === Vocabulary Categories ===
      'vocabulary': 'Vocabulary',
      'phrases': 'Phrases and Expressions',
      'grammar': 'Grammar',
      'dialogues': 'Dialogues and Conversations',
      'cultural_insights': 'Cultural Insights',

      // === Admin ===
      'admin_dashboard': 'Admin Dashboard',
      'admin_users': 'Manage Users',
      'admin_reading': 'Manage Reading',
      'admin_listening': 'Manage Listening',
      'admin_speaking': 'Manage Speaking',

      // === Validation ===
      'email_required': 'Please enter an email',
      'email_invalid': 'Email is invalid',
      'password_required': 'Please enter a password',
      'password_short': 'Password must be at least 6 characters',
      'name_required': 'Please enter a name',
    },
  };
}

class L10n {
  static final AppTranslations delegate = AppTranslations();

  static String t(BuildContext context, String key) {
    return AppTranslations.tr(context, key);
  }
}
