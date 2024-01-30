import "package:database/collection/undeposited_payments/tables/undeposited_payments_db.dart";
import "../../domain/entities/undeposited_payments_entity.dart";
import "../model/undeposited_payments_response_model.dart";

class UnDepositedPaymentsEntityMapper {
  static List<UnDepositedPaymentsDB> mapResModelToDbModel(
      List<UnDepositedPayment>? unDepositedPayments) {
    return unDepositedPayments
            ?.map((e) => UnDepositedPaymentsDB(e.receiptNo,
                paymentMode: e.paymentMode, receiptDate: e.receiptDate))
            .toList() ??
        [];
  }

  static List<UnDepositedPaymentsEntity> mapDbModelToEntity(
      List<UnDepositedPaymentsDB>? unDepositedPaymentsDb) {
    return unDepositedPaymentsDb
            ?.map((e) => UnDepositedPaymentsEntity(
                  receiptNo: e.receiptNo,
                  paymentMode: e.paymentMode,
                  receiptDate: e.receiptDate,
                ))
            .toList() ??
        [];
  }
}
