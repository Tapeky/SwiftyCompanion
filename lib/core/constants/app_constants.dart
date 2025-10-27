class AppConstants {
	// App Info
	static const String appName = 'SwiftyCompanion';
	static const String appVersion = '1.0.0';

	// Storage Keys
	static const accessTokenKey = 'access_token';
	static const refreshTokenKey  = 'refresh_token';
	static const tokenExpiryKey = 'token_expiry';
	static const userDataKey = 'user_data';

	// Routes
	static const String splashRoute = '/';
	static const String loginRoute = '/login';
	static const String searchRoute = '/search';
	static const String profileRoute = '/profile';

	// Animations
	static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
	static const Duration defaultTransitionDuration = Duration(milliseconds: 300);

	// UI
	static const double defaultPadding = 16.0;
	static const double defaultRadius = 12.0;
	static const double avatarSize = 120.0;

	// Cache
	static const Duration userCacheDuration = Duration(hours: 24);
	static const int maxCacheSize = 50;
}