// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_req_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpRequestModel _$RecordPtpRequestModelFromJson(
        Map<String, dynamic> json) =>
    RecordPtpRequestModel(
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
      addressVisited: json['addressVisited'] as String?,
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
      clusterId: json['clusterId'] as String?,
      customerEmail: json['customerEmail'] as String?,
      longitude: json['longitude'] as String?,
      latitude: json['latitude'] as String?,
      customerName: json['customerName'] as String?,
    );

Map<String, dynamic> _$RecordPtpRequestModelToJson(
        RecordPtpRequestModel instance) =>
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
      'addressVisited': instance.addressVisited,
      'visitTypeProof': instance.visitTypeProof,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'imageProof': instance.imageProof,
      'insuranceClaimFormImage': instance.insuranceClaimFormImage,
      'deathCertificateImage': instance.deathCertificateImage,
      'fir': instance.fir,
      'isFIRSeen': instance.isFIRSeen,
      'isInsuranceClaimSeen': instance.isInsuranceClaimSeen,
      'customerName': instance.customerName,
      'customerEmail': instance.customerEmail,
      'clusterId': instance.clusterId,
    };
