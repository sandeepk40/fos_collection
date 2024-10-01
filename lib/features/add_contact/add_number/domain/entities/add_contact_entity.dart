import "package:equatable/equatable.dart";

class AddContactEntity extends Equatable {
  AddContactEntity(
      {this.mobileNumber,
      this.searchedHpaNumber,
      this.primaryMobileNumber,
      this.isSubmitEnabled});

  String? mobileNumber;
  String? primaryMobileNumber;
  String? searchedHpaNumber;
  bool? isSubmitEnabled = false;

  @override
  List<Object?> get props =>
      [mobileNumber, searchedHpaNumber, isSubmitEnabled, primaryMobileNumber];
}
