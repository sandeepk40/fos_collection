part of "add_claims_bloc.dart";

@immutable
abstract class AddClaimsEvent {}

class InitAddClaimsPageEvent extends AddClaimsEvent {}

class SubmitClaimsEvent extends AddClaimsEvent {}
