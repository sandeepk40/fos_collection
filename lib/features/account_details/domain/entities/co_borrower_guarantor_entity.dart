import 'dart:collection';

import 'package:equatable/equatable.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';

class CoBorrowerGuarantorEntity with EquatableMixin {
  String? firstName;
  String? lastName;
  String? middleName;
  AddressEntity? permanentAddress;
  AddressEntity? currentAddress;
  String? mobileNumber;
  String? title;

  CoBorrowerGuarantorEntity(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.permanentAddress,
      this.currentAddress,
      this.mobileNumber,
      this.title});

  String name() => '$firstName $middleName $lastName';

  LinkedHashMap<String, String> coBorrowerDetails() {
    LinkedHashMap<String, String> borrowerTableData = LinkedHashMap();
    borrowerTableData['Name'] = name();
    borrowerTableData['Permanent Address'] = permanentAddress?.address() ?? '';
    borrowerTableData['Current Address'] = currentAddress?.address() ?? '';
    borrowerTableData['Mobile Number'] = mobileNumber ?? '';
    return borrowerTableData;
  }

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        middleName,
        permanentAddress,
        currentAddress,
        mobileNumber,
        title
      ];
}
