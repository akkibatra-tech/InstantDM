abstract class ApiEndpoints {
  // Auth & Meta OAuth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refresh = '/auth/refresh';
  static const String me = '/auth/me';
  static const String metaAuthorizeUrl = '/auth/meta/authorize-url';
  static const String metaCallback = '/auth/meta/callback';

  // Instagram Accounts
  static const String accounts = '/accounts';

  // Automations Engine
  static const String automations = '/automations';

  // Inbox & Messages
  static const String conversations = '/inbox/conversations';
  static const String messages = '/inbox/messages';

  // Contacts & Leads
  static const String contacts = '/contacts';

  // Analytics & Billing
  static const String analyticsOverview = '/analytics/overview';
  static const String billingSubscription = '/billing/subscription';
  static const String presentations = '/automations';
}
