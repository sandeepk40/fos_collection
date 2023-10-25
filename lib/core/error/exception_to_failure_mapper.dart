import 'collection_exception.dart';

CollectionException exceptionToFailure(int? responseCode) {
  switch(responseCode){
    case 404:
      return NotFoundFailure();
    case 400:
      return BadRequestFailure();
    case 500:
      return InternalServerFailure();
    default:
      return UnknownFailure();
  }
}

