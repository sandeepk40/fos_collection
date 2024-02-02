import "../../../../core/extensions/enum_extensions.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/my_task/my_task_entity.dart";
import "../entities/my_task/my_task_type.dart";

class MapperMyTaskEntity {
  List<MyTaskEntity> transform({required Map<String, num?> items}) {
    return items.entries.map((entry) {
      final itemType =
          enumFromString(MyTaskType.values, entry.key, MyTaskType.undefined);
      final unit = itemType == MyTaskType.cashTobeDepositied ? "₹" : "";
      return MyTaskEntity(
          unit: unit, value: entry.value?.toDouble() ?? 0, type: itemType);
    }).toList();
  }

  List<MyTaskEntity> filterBasedOnUserType(
      {required List<MyTaskEntity> items, required UserType userType}) {
    return items.where((value) {
      switch (userType) {
        case UserType.bau:
          return (value.type == MyTaskType.casesToday ||
                  value.type == MyTaskType.cashTobeDepositied ||
                  value.type == MyTaskType.ffContracts ||
                  value.type == MyTaskType.is30Plus6MOBContracts ||
                  value.type == MyTaskType.is3PlusBrokenPTP)
              ? true
              : false;
        case UserType.blm:
          return (value.type == MyTaskType.casesToday ||
                  value.type == MyTaskType.cashTobeDepositied ||
                  value.type == MyTaskType.ffContracts ||
                  value.type == MyTaskType.is30Plus6MOBContracts ||
                  value.type == MyTaskType.is3PlusBrokenPTP)
              ? true
              : false;
        case UserType.bso:
          return (value.type == MyTaskType.casesToday ||
                  value.type == MyTaskType.cashTobeDepositied ||
                  value.type == MyTaskType.ageing1FF ||
                  value.type == MyTaskType.ageing3FF ||
                  value.type == MyTaskType.is3PlusBrokenPTP)
              ? true
              : false;
        case UserType.bfe:
          return (value.type == MyTaskType.casesToday ||
                  value.type == MyTaskType.cashTobeDepositied ||
                  value.type == MyTaskType.ffContracts ||
                  value.type == MyTaskType.is30Plus6MOBContracts ||
                  value.type == MyTaskType.stage3Contracts ||
                  value.type == MyTaskType.is3PlusBrokenPTP)
              ? true
              : false;

        case UserType.bre:
          return (value.type == MyTaskType.casesToday ||
                  value.type == MyTaskType.cashTobeDepositied ||
                  value.type == MyTaskType.ffContracts ||
                  value.type == MyTaskType.is30Plus6MOBContracts ||
                  value.type == MyTaskType.lastPlusCurrentMonthUnpaid ||
                  value.type == MyTaskType.is3PlusBrokenPTP)
              ? true
              : false;

        case UserType.bcv:
          return false;
        case UserType.csb:
          return false;
        case UserType.chb:
          return false;
        case UserType.cnp:
          return false;
        case UserType.cbd:
          return false;
        case UserType.bdm:
          return false;
        case UserType.bpl:
          return false;
        case UserType.b2w:
          return false;
      }
    }).toList();
  }
}
