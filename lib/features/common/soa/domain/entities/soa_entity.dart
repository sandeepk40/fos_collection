import "package:equatable/equatable.dart";

class SOAEntity with EquatableMixin {
  SOAEntity({this.imageurl, this.contractNo, this.dateOfGen});
  String? imageurl;
  String? contractNo;
  String? dateOfGen;

  @override
  List<Object?> get props => [contractNo, imageurl, dateOfGen];
}
