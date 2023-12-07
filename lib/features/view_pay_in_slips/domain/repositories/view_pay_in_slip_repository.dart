import "package:network/repository/models/result.dart";
import "../entities/view_pay_in_slip_entity.dart";

abstract class ViewPayInSlipRepository {
  Future<Result<ViewPayInSlipDataEntity>> fetchViewPayInSlips();
}
