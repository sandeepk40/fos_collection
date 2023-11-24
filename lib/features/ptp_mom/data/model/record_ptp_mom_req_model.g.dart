// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_mom_req_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpMomRequestModel _$RecordPtpMomRequestModelFromJson(
        Map<String, dynamic> json) =>
    RecordPtpMomRequestModel(
      hpaNo: json['hpaNo'] as String,
      contactMode: json['contactMode'] as String,
      actionCode: json['actionCode'] as String,
      disposition: json['disposition'] as String,
      personContacted: json['personContacted'] as String?,
      subDisposition: json['subDisposition'] as String?,
      ptpAmount: json['ptpAmount'] as int?,
      ptpDate: json['ptpDate'] as String?,
      followUpDate: json['followUpDate'] as String?,
      time: json['time'] as String?,
      contactNo: json['contactNo'] as String?,
      address: json['address'] as String?,
      comments: json['comments'] as String?,
      mentionText: json['mentionText'] as String?,
      isVehicleSeen: json['isVehicleSeen'] as bool? ?? false,
      vehicleIsWith: json['vehicleIsWith'] as String?,
      vehicleImage: (json['vehicleImage'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      numberContacted: json['numberContacted'] as String?,
      addressVisitied: json['addressVisitied'] as String?,
      visitTypeProof: json['visitTypeProof'] as String?,
      imageProof: (json['imageProof'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      insuranceClaimFormImage:
          (json['insuranceClaimFormImage'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
      deathCertificateImage: (json['deathCertificateImage'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      fir: (json['fir'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      isFIRSeen: json['isFIRSeen'] as bool? ?? false,
      isInsuranceClaimSeen: json['isInsuranceClaimSeen'] as bool? ?? false,
    )
      ..longitude = json['longitude'] as String?
      ..latitude = json['latitude'] as String?;

Map<String, dynamic> _$RecordPtpMomRequestModelToJson(
        RecordPtpMomRequestModel instance) =>
    <String, dynamic>{
      'hpaNo': instance.hpaNo,
      'contactMode': instance.contactMode,
      'personContacted': instance.personContacted,
      'actionCode': instance.actionCode,
      'disposition': instance.disposition,
      'subDisposition': instance.subDisposition,
      'ptpAmount': instance.ptpAmount,
      'ptpDate': instance.ptpDate,
      'followUpDate': instance.followUpDate,
      'time': instance.time,
      'contactNo': instance.contactNo,
      'address': instance.address,
      'comments': instance.comments,
      'mentionText': instance.mentionText,
      'isVehicleSeen': instance.isVehicleSeen,
      'vehicleIsWith': instance.vehicleIsWith,
      'vehicleImage': instance.vehicleImage,
      'numberContacted': instance.numberContacted,
      'addressVisitied': instance.addressVisitied,
      'visitTypeProof': instance.visitTypeProof,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'imageProof': instance.imageProof,
      'insuranceClaimFormImage': instance.insuranceClaimFormImage,
      'deathCertificateImage': instance.deathCertificateImage,
      'fir': instance.fir,
      'isFIRSeen': instance.isFIRSeen,
      'isInsuranceClaimSeen': instance.isInsuranceClaimSeen,
    };
