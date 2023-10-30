import 'package:equatable/equatable.dart';

class AllocatedAccountsReqModel with EquatableMixin {
  String? allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;

  AllocatedAccountsReqModel(
      {this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize});

  @override
  // TODO: implement props
  List<Object?> get props =>
      [allocationUser, lastSynchDate, pageNumber, pageSize];
}
