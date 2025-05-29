import "dart:typed_data";

import "package:equatable/equatable.dart";
import "dart:convert";

class ReceiptPDFEntity extends Equatable {
  final Uint8List pdfData;

  ReceiptPDFEntity({
    required this.pdfData,
  });

  ReceiptPDFEntity copyWith({
    Uint8List? pdfData,
  }) {
    return ReceiptPDFEntity(pdfData: pdfData ?? this.pdfData);
  }

  String convertStatCardToBase64() {
    return base64.encode(pdfData);
  }

  @override
  List<Object?> get props => [pdfData];
}
