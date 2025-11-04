import 'package:em_signer_flutter/commons/domain/entities/language_entity.dart';

class AppConstants {
  // App Details
  static const String appName = 'EMSigner';
  static const String appVersion = '2.0.0';
  static const String supportEmail = 'support@emsigner.com';

  static const String accept = 'application/json';
  static const String contentType = 'application/json';
  static const String appNameHeader = 'EmsignerMobileApp';
  static const String secretKeyHeader = '4767e127b1a2493d9796eee3f6830c0d';

  static const String googleOAuthIosClientId =
      '851743474169-kht3v6b254lscpc9h8oevupfou3s81mg.apps.googleusercontent.com';
  static const String googleOAuthIosUrlScheme =
      'com.googleusercontent.apps.851743474169-kht3v6b254lscpc9h8oevupfou3s81mg';

  static const String googleOAuthAndroidDebugClientId =
      '851743474169-06g6c6ljo9njnkv751qs3q0jq0rei7cm.apps.googleusercontent.com';

  static const String googleOAuthAndroidReleaseClientId =
      '851743474169-n6g2hrntudmpjsief8ose3ugns2sdhoc.apps.googleusercontent.com';

  static const String defaultUsername = 'archana24@yopmail.com';
  static const String defaultPassword = 'eMudhra@90';

  static const String forgotPasswordV3QA =
      'https://authenticate.sandbox.emudhra.com/forgotPassword.jsp';
  static const String forgotPasswordV3Prod =
      'https://app.e-mudhra.com/forgotPassword.jsp';

  static const String STRIPE_QA_PUBLISHABLE_KEY = 'pk_test_xS7aVMzZ5GBcs8IKXV4cBeG0';
  static const String STRIPE_PROD_PUBLISHABLE_KEY = 'pk_test_xS7aVMzZ5GBcs8IKXV4cBeG0';

  // TODO: Move these secret keys to environment variables or secure storage
  static const String STRIPE_QA_SECRET_KEY = '';
  static const String STRIPE_PROD_SECRET_KEY = '';

  static const String QA_MerchantKey = 'HLLjYU';
  static const String QA_saltKey = 'ztVyQ3V49lSZGnnnYvzOnxnUMYgoO1yx';

  static const String PROD_MerchantKey = 'Fz8LXa';
  static const String PROD_saltKey =
      'MIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDUDnUCfGpyz1ZpXasnhQXUNFFcIUphziKfFvO2gETcXjUhpQPH13zAMSAfsDGDYxipuzHBBlxS7BJFbaRJUQCu5k1eDA8Wioe6bRaCCuRKFDUqSQA8cCKkybIYt1Z3Ndew34o2dPxdg7dF4xXyCUtbhIf75CAxcKfgNR8HHCnhsAjl3dM2C/n7tKwyBvbTPkcmCxJSWxcLBhERmQ4jx1KDxCXGh1HA4s0zJXF3Dk3PM5Mi7Qt2kq4moDMy8q5GRYnDdQ0vNAZYrETZakN95c31A+/HBB++HvQcIoHJrTD6ecCKLqdJyOOyhhYOa/oQbRr60Nc9j4h6N0PGdSXWDzsZAgMBAAECggEBAK7ID7dx1sc0j9OeydBz+t7yFFEse0NsBOs9nrjAtoEwAPjvKtOPkBpVI1YbAmR5zD0xtouTc4tBWrnw6eUoJ7kAx6oJpHH+0mpdOZ0L3ygTydJFgzVNc7CBMhLfIhx1u4bkaOYDvHJTez7WMiNhd8RB01dRqxs08JmDD0Tr+LUzw13gUMiejlVqM6wfxeWeSCof4YDy9DFEKQidAiKIPNvTHHXebSKPHmoiJBsTffTH9tvbKoMnlfNiIwPg7YpH2iB1Q4NvZV0rptoWd2U+Orv0M4Xy+vCPMC8dfsjvuVKTYHW4tf/WjKYvH0RcR3ZyYir/esBVGqiHnSwxDE6+f2UCgYEA821KFtpDFc99qIib/WI2jw3fwVLGThFZqqieGL/O4OKanNpV+zBW4dngvNAIZtjTPPyjDwL6YCdT/5N+9M5kVFuAU0Xfvd1PlSqzCr9mIyainIbU1aGy+rhHeV+zw/gZAT7ybhOTsU/ZPxpQQ1I6XeN7yGNJC+kst3fAjEeEE/MCgYEA3wJfTC+BGyrGwCUYjwnugxftYrqMEG2KqiY0P28YsoTfsi2JvA5DbsHk5o94jJkNKOBaD1c2C5ryygI1cuK6nW+UXjG2Uy4wJFcfl4LzqkizU38XVBDM74klQTUCxAGaI64g2wuGBbvHYwUO1pBGjiWmtPzmpkh90n3tIchjE8MCgYEAlnEpw9vacAVPHLRo630iSOEDM2BrzF2us+kH5DXOrm99rIjHcLlcSLK10RskxiMk0eE1CRcHFBvaLu7CHJvdp8DxGwXpFFdNUtwT0QWfIwRCpUgzC2Cm04rGKX37BJc1JO75NwyET6YQlo41opWUGuh3XM33nBPcnfq1ljywpP8CgYAmG6KrQybdvJaP+QbUUo8maa1QBK6wk/dxEew1tsdSojATo4J41zsgrxNtbrDb3b+I76WUH4QFwamhaXU2t5XKF2oUGoycdDUX0Kd+XYtD2v6B0yLqY6CRgi8SkHtzgQ6U8El/BN4XFrqAqjmZ4rebzMVLAjhry9FsacZe0n5TvwKBgQDX0Zx3NArqx+P1mCQdMCmmTd53d2Z4h4ktz0hGLzlm5X88d7daSe9qzlqPNLueF1QozD3IxCdIU0OkNsXzvnvgsx4tVYOH4deAVoMlkGLY7ViXmqiethcygVUeVbfP/WlvYw5nd3ApwavgQaMeyl2IzsmiA0yZZD+moUpU4X71ug==';

  static const String iOS_STORE_URL =
      'https://apps.apple.com/app/com.emudhra.emSigner';
  static const String ANDROID_STORE_URL =
      'https://play.google.com/store/apps/details?id=com.emudhra.emSigner';

  static const String VERSION_PROD_UPDATE_URL =
      'https://www.emsigner.com/downloads/version.json';
  static const String VERSION_QA_UPDATE_URL =
      'https://qa-int.emsigner.com/downloads/version.json';

  //Azure Client Id and Tenant Id
  static const String clientId = "ac27865a-9f1f-4563-b768-51745aaf9b5b";
  static const String QA_clientId = "a1ffa1ed-35df-4db9-98fa-620eb75855bd";
  // static const String tenantId = "11219a1f-9e62-4056-8ee2-d013be03405f";
  static const String tenantId = "common";

  static const String microsoftScope =
      "api://ac27865a-9f1f-4563-b768-51745aaf9b5b/access_as_user";
      static const String QA_microsoftScope =
      "api://a1ffa1ed-35df-4db9-98fa-620eb75855bd/access_as_user";
  static const String redirectUri =
      "https://login.microsoftonline.com/common/oauth2/nativeclient";

  // Timeouts
  static const int networkTimeout = 600; // in seconds

  // Other App-Wide Constants
  static const String defaultLocale = 'en_US';

  static const int maxCacheItems = 100;

  static LanguageEntity defaultLanguage =
      LanguageEntity(languageCode: 'en', countryCode: 'US', name: 'English');

  static List<LanguageEntity> supportedLanguages = [
    LanguageEntity(languageCode: 'en', countryCode: 'US', name: 'English'),
    // LanguageEntity(languageCode: 'af', countryCode: 'ZA', name: 'Afrikaans'),
    // LanguageEntity(
    //     languageCode: 'az', countryCode: 'AZ', name: 'Azerbaycan dili'),
    LanguageEntity(
        languageCode: 'id', countryCode: 'ID', name: 'Bahasa Indonesia'),
    // LanguageEntity(languageCode: 'bs', countryCode: 'BA', name: 'Bosanski'),
    // LanguageEntity(languageCode: 'bg', countryCode: 'BG', name: 'Български'),
    // LanguageEntity(languageCode: 'cs', countryCode: 'CZ', name: 'český'),
    // LanguageEntity(languageCode: 'da', countryCode: 'DK', name: 'Dansk'),
    LanguageEntity(languageCode: 'de', countryCode: 'DE', name: 'Deutsche'),

    // LanguageEntity(languageCode: 'et', countryCode: 'EE', name: 'eesti keeles'),
    LanguageEntity(languageCode: 'es', countryCode: 'ES', name: 'Español'),
    // LanguageEntity(languageCode: 'el', countryCode: 'EL', name: 'Έλληνας'),
    LanguageEntity(languageCode: 'fr', countryCode: 'FR', name: 'Français'),
    // LanguageEntity(languageCode: 'ha', countryCode: 'NG', name: 'Hausa'),
    // LanguageEntity(languageCode: 'hr', countryCode: 'HR', name: 'Hrvatski'),
    LanguageEntity(languageCode: 'it', countryCode: 'IT', name: 'Italiano'),
    LanguageEntity(languageCode: 'th', countryCode: 'TH', name: 'ไทย'),
    // LanguageEntity(languageCode: 'sw', countryCode: 'SW', name: 'Kiswahili'),
    // LanguageEntity(
    //     languageCode: 'lv', countryCode: 'LV', name: 'Latviešu valoda'),
    // LanguageEntity(languageCode: 'hu', countryCode: 'HU', name: 'Magyar'),
    // LanguageEntity(languageCode: 'ms', countryCode: 'MS', name: 'Melayu'),
    LanguageEntity(languageCode: 'nl', countryCode: 'NL', name: 'Nederlands'),
    // LanguageEntity(languageCode: 'no', countryCode: 'NO', name: 'Norsk'),
    // LanguageEntity(languageCode: 'pl', countryCode: 'PL', name: 'Polski'),
    LanguageEntity(languageCode: 'pt', countryCode: 'BR', name: 'portuguesa'),
    // LanguageEntity(languageCode: 'ru', countryCode: 'RU', name: 'Русский'),
    // LanguageEntity(languageCode: 'ro', countryCode: 'RO', name: 'Romanian'),
    // LanguageEntity(languageCode: 'sv', countryCode: 'SE', name: 'Svenska'),
    // LanguageEntity(languageCode: 'sq', countryCode: 'XK', name: 'Shqiptar'),
    // LanguageEntity(languageCode: 'sk', countryCode: 'SK', name: 'Slovensky'),
    // LanguageEntity(languageCode: 'so', countryCode: 'SO', name: 'Soomaaliga'),
    // LanguageEntity(languageCode: 'sr', countryCode: 'ME', name: 'Srpski'),
    // LanguageEntity(languageCode: 'fi', countryCode: 'FI', name: 'Suomalainen'),
    // LanguageEntity(languageCode: 'vi', countryCode: 'VN', name: 'Tiếng Việt'),
    // LanguageEntity(languageCode: 'tr', countryCode: 'TR', name: 'Türk'),
    // LanguageEntity(languageCode: 'uk', countryCode: 'UA', name: 'Українська'),
    // LanguageEntity(languageCode: 'ur', countryCode: 'PK', name: 'اردو'),
    // LanguageEntity(languageCode: 'am', countryCode: 'ET', name: 'አማርኛ'),
    // LanguageEntity(languageCode: 'ka', countryCode: 'GE', name: 'ქართული'),
    LanguageEntity(languageCode: 'ar', countryCode: 'AE', name: 'العربية'),
    // LanguageEntity(languageCode: 'zh', countryCode: 'CN', name: '中文'),
    // LanguageEntity(languageCode: 'ja', countryCode: 'JP', name: '日本語'),
    // LanguageEntity(languageCode: 'ko', countryCode: 'KR', name: '한국어'),
    // LanguageEntity(languageCode: 'fa', countryCode: 'IR', name: 'فارسی'),
    // LanguageEntity(languageCode: 'he', countryCode: 'IL', name: 'עברית'),
    // Indian Regional Languages
    // LanguageEntity(languageCode: 'kn', countryCode: 'IN', name: 'ಕನ್ನಡ'),
    LanguageEntity(languageCode: 'hi', countryCode: 'IN', name: 'हिंदी'),
    // LanguageEntity(languageCode: 'ta', countryCode: 'IN', name: 'தமிழ்'),
    // LanguageEntity(languageCode: 'te', countryCode: 'IN', name: 'తెలుగు'),
    // LanguageEntity(languageCode: 'bn', countryCode: 'IN', name: 'বাংলা'),
    // LanguageEntity(languageCode: 'gu', countryCode: 'IN', name: 'ગુજરાતી'),
    // LanguageEntity(languageCode: 'ml', countryCode: 'IN', name: 'മലയാളം'),
    // LanguageEntity(languageCode: 'mr', countryCode: 'IN', name: 'मराठी'),
    // LanguageEntity(languageCode: 'pa', countryCode: 'IN', name: 'ਪੰਜਾਬੀ'),
    // LanguageEntity(languageCode: 'ps', countryCode: 'AF', name: 'پښتو'),
  ];
}
