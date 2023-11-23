import "package:equatable/equatable.dart";

class RecordPtpMomRequestModel with EquatableMixin {
  String modeOfContact;
  String? personContacted;
  String disposition;
  String? subDisposition;
  int? ptpAmount;
  String? ptpDate;
  String? followUpDate;
  String? time;
  String? contactNo;
  String? address;
  String? comments;
  String? mentionText;
  bool isVehicleSeen;
  String? vehicleIsWith;
  List<String> vehicleImage;
  String? numberContacted;
  String? addressVisitied;
  String? visitTypeProof;
  List<String> imageProof;
  List<String> insuranceClaimFormImage;
  List<String> deathCertificateImage;
  List<String> firImage;
  bool isFIRSeen;
  bool isInsuranceClaimSeen;

  RecordPtpMomRequestModel({
    required this.modeOfContact,
    required this.disposition,
    this.personContacted,
    this.subDisposition,
    this.ptpAmount,
    this.ptpDate,
    this.followUpDate,
    this.time,
    this.contactNo,
    this.address,
    this.comments,
    this.mentionText,
    this.isVehicleSeen = false,
    this.vehicleIsWith,
    this.vehicleImage = const [],
    this.numberContacted,
    this.addressVisitied,
    this.visitTypeProof,
    this.imageProof = const [],
    this.insuranceClaimFormImage = const [],
    this.deathCertificateImage = const [],
    this.firImage = const [],
    this.isFIRSeen = false,
    this.isInsuranceClaimSeen = false,
  });

  // Convert the model to a JSON Map
  Map<String, dynamic> toJson() {
    return {
      'modeOfContact': modeOfContact,
      'disposition': disposition,
      'personContacted': personContacted,
      'subDisposition': subDisposition,
      'ptpAmount': ptpAmount,
      'ptpDate': ptpDate,
      'followUpDate': followUpDate,
      'time': time,
      'contactNo': contactNo,
      'address': address,
      'isVehicleSeen': isVehicleSeen,
      'vehicleIsWith': vehicleIsWith,
      'vehicleImage': vehicleImage,
      'numberContacted': numberContacted,
      'addressVisitied': addressVisitied,
      'imageProof': imageProof,
      'insuranceClaimFormImage': insuranceClaimFormImage,
      'deathCertificateImage': deathCertificateImage,
      'fir': firImage,
      'isFIRSeen': isFIRSeen,
      'isInsuranceClaimSeen': isInsuranceClaimSeen,
      'mentionText': mentionText
    };
  }

  @override
  List<Object?> get props => [
        modeOfContact,
        disposition,
        personContacted,
        subDisposition,
        ptpAmount,
        ptpDate,
        followUpDate,
        time,
        contactNo,
        address,
        comments,
        mentionText,
        isVehicleSeen,
        vehicleIsWith,
        vehicleImage,
        numberContacted,
        addressVisitied,
        imageProof,
        insuranceClaimFormImage,
        deathCertificateImage,
        firImage,
        isFIRSeen,
        isInsuranceClaimSeen,
      ];
}
