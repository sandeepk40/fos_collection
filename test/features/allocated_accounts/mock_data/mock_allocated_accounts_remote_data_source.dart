import 'dart:convert';
import "package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart";
import 'package:mocktail/mocktail.dart';

final allocatedAccountsResponse = json.decode(
    '''{status: success, data: {totalCount: 24, allocatedAccounts: [{loanAccountNumber: 96457, overdueDemand: 40004000, currentDemand: 8590, riskRating: medium, dueDate: 02 Dec 2018, openingDPD: 65, currentDPD: 23, lastEMIDate: 15 Jul 2023, isCCReferred: false, accountStatus: PD, allocatedUser: true}, {firstName: ANWAR   ALAM, middleName: SHEKH MULTAN, loanAccountNumber: 6577790, overdueDemand: 4754000, currentDemand: 325544, riskRating: medium, dueDate: 16 Feb 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 05 Mar 2024, isCCReferred: false, accountStatus: BD, allocatedUser: true}, {firstName: Harsh, middleName: Test, lastName: GUNNALA, loanAccountNumber: 4835469, overdueDemand: 3100000, currentDemand: 3000, riskRating: medium, dueDate: 16 Feb 2023, openingDPD: 17, currentDPD: 23, lastEMIDate: 15 Nov 2022, isCCReferred: false, accountStatus: BD, allocatedUser: true}, {firstName: Priya, lastName: S, loanAccountNumber: 7547316, overdueDemand: 2308071, currentDemand: 197630, riskRating: medium, dueDate: 16 Feb 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 15 Sep 2024, isCCReferred: false, accountStatus: BD, allocatedUser: true}, {firstName: RAJENDRA KUMAR SHARMA, middleName: , lastName: , loanAccountNumber: 5685983, overdueDemand: 3349000, currentDemand: 299401, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 05 Mar 2023, isCCReferred: true, accountStatus: NPC, allocatedUser: true}, {firstName: RAJENDRA KUMAR SHARMA, middleName: , lastName: , loanAccountNumber: 5355707, overdueDemand: 2900000, currentDemand: 320694, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 12, currentDPD: 24, lastEMIDate: 20 Aug 2023, isCCReferred: true, accountStatus: NPC, allocatedUser: true}, {firstName: DINESHA, lastName: SINGH, loanAccountNumber: 5264167, overdueDemand: 2782600, currentDemand: 4090, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 05 Aug 2023, isCCReferred: false, accountStatus: PD, allocatedUser: true}, {firstName: RAJENDRA KUMAR SHARMA, middleName: , lastName: , loanAccountNumber: 5024265, overdueDemand: 2770000, currentDemand: 186231, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 4444444, currentDPD: 45454545, badDebtDate: 05 Jul 2023, lastEMIDate: 20 Feb 2023, isCCReferred: true, accountStatus: NPC, disposalLossDate: 05 Jul 2023, allocatedUser: true}, {firstName: SAJANI    MANDAL, middleName: TARAK CHANDRA MANDAL, loanAccountNumber: 5225850, overdueDemand: 2700000, currentDemand: 6408, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, badDebtDate: 05 Jul 2023, lastEMIDate: 05 Jul 2023, isCCReferred: false, accountStatus: PD, disposalLossDate: 05 Jul 2023, allocatedUser: true}, {firstName: KRISHAN   LAL, middleName: SADHU RAM, loanAccountNumber: 5287441, overdueDemand: 2611000, currentDemand: 31708, riskRating: Medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 10 Oct 2023, isCCReferred: false, accountStatus: HBC, allocatedUser: true}]}}''');

final allocatedAccountsSearchResponse = json.decode(
    '''{status: success, data: {totalCount: 24, allocatedAccounts: [{loanAccountNumber: 96457, overdueDemand: 40004000, currentDemand: 8590, riskRating: medium, dueDate: 02 Dec 2018, openingDPD: 65, currentDPD: 23, lastEMIDate: 15 Jul 2023, isCCReferred: false, accountStatus: PD, allocatedUser: true}, {firstName: ANWAR   ALAM, middleName: SHEKH MULTAN, loanAccountNumber: 6577790, overdueDemand: 4754000, currentDemand: 325544, riskRating: medium, dueDate: 16 Feb 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 05 Mar 2024, isCCReferred: false, accountStatus: BD, allocatedUser: true}, {firstName: Harsh, middleName: Test, lastName: GUNNALA, loanAccountNumber: 4835469, overdueDemand: 3100000, currentDemand: 3000, riskRating: medium, dueDate: 16 Feb 2023, openingDPD: 17, currentDPD: 23, lastEMIDate: 15 Nov 2022, isCCReferred: false, accountStatus: BD, allocatedUser: true}, {firstName: Priya, lastName: S, loanAccountNumber: 7547316, overdueDemand: 2308071, currentDemand: 197630, riskRating: medium, dueDate: 16 Feb 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 15 Sep 2024, isCCReferred: false, accountStatus: BD, allocatedUser: true}, {firstName: RAJENDRA KUMAR SHARMA, middleName: , lastName: , loanAccountNumber: 5685983, overdueDemand: 3349000, currentDemand: 299401, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 05 Mar 2023, isCCReferred: true, accountStatus: NPC, allocatedUser: true}, {firstName: RAJENDRA KUMAR SHARMA, middleName: , lastName: , loanAccountNumber: 5355707, overdueDemand: 2900000, currentDemand: 320694, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 12, currentDPD: 24, lastEMIDate: 20 Aug 2023, isCCReferred: true, accountStatus: NPC, allocatedUser: true}, {firstName: DINESHA, lastName: SINGH, loanAccountNumber: 5264167, overdueDemand: 2782600, currentDemand: 4090, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 05 Aug 2023, isCCReferred: false, accountStatus: PD, allocatedUser: true}, {firstName: RAJENDRA KUMAR SHARMA, middleName: , lastName: , loanAccountNumber: 5024265, overdueDemand: 2770000, currentDemand: 186231, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 4444444, currentDPD: 45454545, badDebtDate: 05 Jul 2023, lastEMIDate: 20 Feb 2023, isCCReferred: true, accountStatus: NPC, disposalLossDate: 05 Jul 2023, allocatedUser: true}, {firstName: SAJANI    MANDAL, middleName: TARAK CHANDRA MANDAL, loanAccountNumber: 5225850, overdueDemand: 2700000, currentDemand: 6408, riskRating: medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, badDebtDate: 05 Jul 2023, lastEMIDate: 05 Jul 2023, isCCReferred: false, accountStatus: PD, disposalLossDate: 05 Jul 2023, allocatedUser: true}, {firstName: KRISHAN   LAL, middleName: SADHU RAM, loanAccountNumber: 5287441, overdueDemand: 2611000, currentDemand: 31708, riskRating: Medium, dueDate: 02 Dec 2023, openingDPD: 65, currentDPD: 23, lastEMIDate: 10 Oct 2023, isCCReferred: false, accountStatus: HBC, allocatedUser: true}]}}''');

final allocatedAccountsSearchNoDataResponse = json.decode(
    '''{status: success, data: {totalCount: null, allocatedAccounts: null}}''');

class MockAllocatedAccountSuccessApi extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? searchText,
  }) async {
    final value =
        AllocatedAccountRespModel.fromJson(allocatedAccountsResponse.data!);
    return Future.value(value);
  }
}

class MockAllocatedAccountNoSearchResponseApi extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? searchText,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountsSearchNoDataResponse.data!);
    return Future.value(value);
  }
}

class MockAllocatedAccountSearchResponseApi extends Mock
    implements AllocatedAccountApi {
  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? rollRate,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? searchText,
  }) async {
    final value = AllocatedAccountRespModel.fromJson(
        allocatedAccountsSearchResponse.data!);
    return Future.value(value);
  }
}
