import 'package:fos_collection/features/accounts/data/model/account_listing_response_model.dart';

class AccountResponseModel {
  AccountResponseModel({
    required this.account,
    this.totalCount,
  });

  AccountResponseModel.fromJson(dynamic json) {
    if (json['account'] != null) {
      account = [];
      json['account'].forEach((v) {
        account.add(AccountListingModel.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }
  List<AccountListingModel> account = [];
  int? totalCount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['account'] = account.map((v) => v.toJson()).toList();
    map['totalCount'] = totalCount;
    return map;
  }
}
