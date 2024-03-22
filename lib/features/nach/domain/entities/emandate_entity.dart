import "package:equatable/equatable.dart";

class EMandateEntity with EquatableMixin {
  EMandateEntity({this.eMandateStatus});
  String? eMandateStatus;

  @override
  List<Object?> get props => [eMandateStatus];
}
