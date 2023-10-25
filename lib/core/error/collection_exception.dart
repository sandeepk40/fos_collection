
import 'package:equatable/equatable.dart';

abstract class CollectionException extends Equatable {
  // Override this method from the Equatable and give it list of the props
  @override
  List<Object> get props => [];
}

// General Failure
class NoInternetFailure extends CollectionException {
  NoInternetFailure() : super();
}

class InternalServerFailure extends CollectionException {
  InternalServerFailure() : super();
}

class BadRequestFailure extends CollectionException {
  BadRequestFailure() : super();
}

class NotFoundFailure extends CollectionException {
  NotFoundFailure() : super();
}

class InvalidInputFailure extends CollectionException {
  InvalidInputFailure() : super();
}

class InvalidOutputFailure extends CollectionException {
  InvalidOutputFailure() : super();
}

class UnknownFailure extends CollectionException {
  UnknownFailure() : super();
}
class ServiceError extends CollectionException {
 ServiceError(this.errorCode, this.errorMsg);
final String errorCode;
final String errorMsg;

@override
List<Object> get props => [errorCode,errorMsg];

}