import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_response_model.dart';
import 'package:network/endpoints/common/error_response.dart';

class AllocatedAccountsResponseModel {
  String status = '';
  AllocatedAccountDetailsModel? data;
  ErrorResponse? errorResponse;

  AllocatedAccountsResponseModel(
      {required this.status, this.data, this.errorResponse});

  AllocatedAccountsResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = AllocatedAccountDetailsModel.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class AllocatedAccountDetailsModel {
  List<AllocatedAccountModel> account = [];
  String? totalCount;

  AllocatedAccountDetailsModel({
    required this.account,
    this.totalCount,
  });

  AllocatedAccountDetailsModel.fromJson(dynamic json) {
    if (json['allocatedAccounts'] != null) {
      account = [];
      json['allocatedAccounts'].forEach((v) {
        account.add(AllocatedAccountModel.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['allocatedAccounts'] = account.map((v) => v.toJson()).toList();
    map['totalCount'] = totalCount;
    return map;
  }
}
