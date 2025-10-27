import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
	final String message;
	const Failure(this.message);

	@override
	List<Object?> get props => [message];
}

class ServerFailure extends Failure {
	const ServerFailure([String message = 'Server Failure'])
		: super(message);
}

class NetworkFailure extends Failure {
	const NetworkFailure([String message = 'Network Failure'])
		: super(message);
}

class AuthentificationFailure extends Failure {
	const AuthentificationFailure([String message = 'Authentification Failure'])
		: super(message);
}

class NotFoundFailure extends Failure {
	const NotFoundFailure([String message = 'Not Found Failure'])
		: super(message);
}

class CacheFailure extends Failure {
	const CacheFailure([String message = 'Cache Failure'])
		: super(message);
}

class TimeoutFailure extends Failure {
	const TimeoutFailure([String message = 'Timeout Failure'])
		: super(message);
}

class ValidationFailure extends Failure {
	const ValidationFailure([String message = 'Validation Failure'])
		: super(message);
}

class UnknownFailure extends Failure {
	const UnknownFailure([String message = 'Unknown Failure'])
		: super(message);
}