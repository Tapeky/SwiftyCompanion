class ApiConstants {
	static const String baseUrl = 'https://api.intra.42.fr';
	static const String apiVersion = 'v2';

	// oAuth endpoints
	static const String oauthAuthorize = '/oauth/authorize';
	static const String oauthToken = '/oauth/token';

	// API Endpoints
	static const String users = '/users';
	static const String me = '/me';
	static const String projectsUsers = '/projects_users';
	static const String skills = '/skills';
	static const String cursusUsers = '/cursus_users';

	// Scopes
	static const String scopePublic = 'public';

	// Pagination
	static const int defaultPageSize = 20;
	static const int maxPageSize = 100;

	// Timeouts
	static const Duration connectionTimeout = Duration(seconds: 30);
	static const Duration receiveTimeout = Duration(seconds: 30);
}