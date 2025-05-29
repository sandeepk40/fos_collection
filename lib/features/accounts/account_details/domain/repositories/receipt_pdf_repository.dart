import "package:network/repository/models/result.dart";

import "../entities/receipt_pdf_entity.dart";

abstract class ReceiptPDFRepository {
  Future<Result<ReceiptPDFEntity>> getReceiptPDF({String? receiptNo});
}
