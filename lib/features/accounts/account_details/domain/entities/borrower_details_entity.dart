import "dart:collection";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "contact_address_entity.dart";
import "../../presentation/ui/components/table_widget.dart";

class BorrowerDetailsEntity {
  //Individual
  String? firstName;
  String? lastName;
  String? middleName;
  String? fatherName;
  ContactAddressEntity? permanentAddress;
  ContactAddressEntity? currentAddress;
  ContactAddressEntity? officeAddress;
  String? mobileNumber;
  String? altMobileNumber;
  String? unverifiedContactNumbers;
  String? segment;
  String? segmentSubType;
  String? clusterId;

  //Non-Individual
  String? entityName;
  String? constitution;
  ContactAddressEntity? registeredAddress;
  ContactAddressEntity? businessAddress;
  String? officePhoneNo;
  String? representativeName;
  String? representativeDesignation;
  String? representativeMobileNo;
  String? representativeEmailId;

  bool isIndividual;
  String? borrowerTitle;

  List<ContactAddressEntity>? contactAddress;
  List<ContactNumberEntity>? contactNumbers;

  bool isSmeAccount;

  BorrowerDetailsEntity({
    this.firstName,
    this.lastName,
    this.middleName,
    this.fatherName,
    this.permanentAddress,
    this.currentAddress,
    this.officeAddress,
    this.mobileNumber,
    this.altMobileNumber,
    this.unverifiedContactNumbers,
    this.segment,
    this.segmentSubType,
    this.clusterId,
    this.borrowerTitle,
    this.isIndividual = false,
    this.representativeEmailId,
    this.representativeMobileNo,
    this.representativeDesignation,
    this.representativeName,
    this.officePhoneNo,
    this.businessAddress,
    this.registeredAddress,
    this.constitution,
    this.entityName,
    this.contactNumbers,
    this.contactAddress,
    this.isSmeAccount = false,
  }) {
    if (!isSmeAccount) setupAddressMobile();
  }

  String name() => "${firstName ?? ""} ${middleName ?? ""} ${lastName ?? ""}";

  LinkedHashMap<String, List<TableCell>> borrowerDetails() {
    LinkedHashMap<String, List<TableCell>> borrowerTableData = LinkedHashMap();
    borrowerTableData[kBorrowerTitle] = [
      TableCell(cellText: "", isHeader: true)
    ];
    if (isIndividual) {
      borrowerTableData[kClusterId] = [TableCell(cellText: clusterId ?? "")];
      borrowerTableData[kName] = [TableCell(cellText: name())];
      borrowerTableData[kFatherName] = [TableCell(cellText: fatherName ?? "")];
      borrowerTableData[kPermanentAddress] = [
        TableCell(cellText: permanentAddress?.address() ?? "")
      ];
      borrowerTableData[kCurrentAddress] = [
        TableCell(cellText: currentAddress?.address() ?? "")
      ];
      borrowerTableData[kOfficeAddress] = [
        TableCell(cellText: officeAddress?.address() ?? "")
      ];
      borrowerTableData[kMobileNumber] = [
        TableCell(cellText: mobileNumber ?? "")
      ];
      if (_hasUnverifiedContact()) {
        borrowerTableData[kUnverifiedContctNumbers] = [
          TableCell(cellText: kView, isHyperLink: true)
        ];
      }
      borrowerTableData[kAltMobileNumber] = [
        TableCell(cellText: altMobileNumber ?? "")
      ];
      borrowerTableData[kCustomerSegmentation] = [
        TableCell(cellText: segment ?? "")
      ];
      borrowerTableData[kCustomerSegmentationSubtype] = [
        TableCell(cellText: segmentSubType ?? "")
      ];
    } else {
      borrowerTableData[kClusterId] = [TableCell(cellText: clusterId ?? "")];
      borrowerTableData[kEntityName] = [TableCell(cellText: entityName ?? "")];
      borrowerTableData[kConstitution] = [
        TableCell(cellText: constitution ?? "")
      ];
      borrowerTableData[kRegisteredAddress] = [
        TableCell(
            cellText: isSmeAccount
                ? registeredAddress?.addressLine1 ?? ""
                : registeredAddress?.address() ?? "")
      ];
      borrowerTableData[kPlaceOfBusinessAddress] = [
        TableCell(
            cellText: isSmeAccount
                ? businessAddress?.addressLine1 ?? ""
                : businessAddress?.address() ?? "")
      ];
      borrowerTableData[kOfficePhoneNumber] = [
        TableCell(cellText: officePhoneNo ?? "")
      ];
      borrowerTableData[kRepresentativeName] = [
        TableCell(cellText: representativeName ?? "")
      ];
      borrowerTableData[kRepresentativeDesignation] = [
        TableCell(cellText: representativeDesignation ?? "")
      ];
      borrowerTableData[kRepresentativeMobileNo] = [
        TableCell(cellText: representativeMobileNo ?? "")
      ];
      borrowerTableData[kRepresentativeEmailId] = [
        TableCell(cellText: representativeEmailId ?? "")
      ];
    }
    return borrowerTableData;
  }

  LinkedHashMap<String, List<TableCell>> smeBorrowerDetails() {
    LinkedHashMap<String, List<TableCell>> borrowerTableData = LinkedHashMap();
    borrowerTableData[kBorrowerTitle] = [
      TableCell(cellText: "", isHeader: true)
    ];
    borrowerTableData[kClusterId] = [TableCell(cellText: clusterId ?? "")];
    borrowerTableData[kName] = [TableCell(cellText: firstName ?? "")];
    borrowerTableData[kFatherName] = [TableCell(cellText: fatherName ?? "")];
    borrowerTableData[kPermanentAddress] = [
      TableCell(cellText: permanentAddress?.addressLine1 ?? "")
    ];
    borrowerTableData[kCurrentAddress] = [
      TableCell(cellText: currentAddress?.addressLine1 ?? "")
    ];
    borrowerTableData[kOfficeAddress] = [
      TableCell(cellText: officeAddress?.addressLine1 ?? "")
    ];
    borrowerTableData[kMobileNumber] = [
      TableCell(cellText: mobileNumber ?? "")
    ];

    borrowerTableData[kAltMobileNumber] = [
      TableCell(cellText: altMobileNumber ?? "")
    ];

    borrowerTableData[kOfficePhoneNumber] = [
      TableCell(cellText: officePhoneNo ?? "")
    ];

    borrowerTableData[kRepresentativeName] = [
      TableCell(cellText: representativeName ?? "")
    ];
    borrowerTableData[kRepresentativeMobileNo] = [
      TableCell(cellText: representativeMobileNo ?? "")
    ];
    borrowerTableData[kRepresentativeEmailId] = [
      TableCell(cellText: representativeEmailId ?? "")
    ];

    borrowerTableData[kCustomerSegmentation] = [
      TableCell(cellText: segment ?? "")
    ];
    borrowerTableData[kCustomerSegmentationSubtype] = [
      TableCell(cellText: segmentSubType ?? "")
    ];

    return borrowerTableData;
  }

  void setupAddressMobile() {
    if (isIndividual) {
      permanentAddress =
          getAddress(contactAddress ?? [], kPermanentAddressType);
      currentAddress = getAddress(contactAddress ?? [], kCurrentAddressType);
      officeAddress = getAddress(contactAddress ?? [], kOfficeAddressType);
      mobileNumber = getMobile(contactNumbers ?? [], kPrimaryNumber);
      altMobileNumber = getMobile(contactNumbers ?? [], kAlternateNumber);
    } else {
      businessAddress = getAddress(contactAddress ?? [], kOfficeAddressType);
      registeredAddress =
          getAddress(contactAddress ?? [], kPermanentAddressType);
      officePhoneNo = getMobile(contactNumbers ?? [], kAlternateNumber);
      representativeMobileNo = getMobile(contactNumbers ?? [], kPrimaryNumber);
    }
  }

  bool _hasUnverifiedContact() {
    return contactNumbers?.any((element) => element.isUnverified ?? false) ??
        false;
  }

  ContactAddressEntity getAddress(
      List<ContactAddressEntity> contactAddresses, String type) {
    for (var address in contactAddresses) {
      if (address.type?.toLowerCase() == type.toLowerCase()) {
        return ContactAddressEntity(
            addressLine1: address.addressLine1,
            addressLine2: address.addressLine2,
            zipCode: address.zipCode,
            city: address.city,
            state: address.state,
            type: address.type);
      }
    }
    return ContactAddressEntity();
  }

  String getMobile(List<ContactNumberEntity> contactNumbers, String type) {
    for (var mobile in contactNumbers) {
      if (mobile.type?.toLowerCase() == type.toLowerCase()) {
        return mobile.phoneNumber ?? "";
      }
    }
    return "";
  }
}
