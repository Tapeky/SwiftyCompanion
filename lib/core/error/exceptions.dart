class ServerException implements Exception {
  final String? message;
  final int? statusCode;
  ServerException({this.message, this.statusCode});

  @override
  String toString() => 'ServerException: $message, Status Code: $statusCode';
}

class NotFoundException implements Exceptions {
	final String? message;
	NotFoundException({this.message});

	@override
	String toString() => 'NotFoundException: $message';
}

class AuthentificationException implements Exception {
	final String? message;
	AuthentificationException({this.message});

	@override
	String toString() => 'AuthentificationException: $message';
}

class CacheException implements Exception {
	final String? message;
	CacheException({this.message});

	@override
	String toString() => 'CacheException: $message';
}

class NetworkException implements Exception {
	final String? message;
	NetworkException({this.message});

	@override
	String toString() => 'NetworkException: $message';
}

class TimeoutException implements Exception {
	final String? message;
	TimeoutException({this.message});

	@override
	String toString() => 'TimeoutException: $message';
}

class ValidationException implements Exception {
	final String? message;
	ValidationException({this.message});

	@override
	String toString() => 'ValidationException: $message';
}