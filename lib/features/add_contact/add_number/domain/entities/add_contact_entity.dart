import "package:equatable/equatable.dart";

class AddContactEntity extends Equatable {
  AddContactEntity({this.mobileNumber,this.searchedHpaNumber,this.isSubmitEnabled});
  String? mobileNumber;
  String? searchedHpaNumber;
  bool? isSubmitEnabled = false;

  @override
  List<Object?> get props => [mobileNumber,searchedHpaNumber, isSubmitEnabled];
}
