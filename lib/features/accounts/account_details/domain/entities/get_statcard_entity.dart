import "dart:typed_data";

import "package:equatable/equatable.dart";
import "dart:convert";

class GetStatCardEntity extends Equatable {
  final Uint8List pdfData;

  GetStatCardEntity({
    required this.pdfData,
  });

  GetStatCardEntity copyWith({
    Uint8List? pdfData,
  }) {
    return GetStatCardEntity(pdfData: pdfData ?? this.pdfData);
  }

  String convertStatCardToBase64() {
    return base64.encode(pdfData);
  }

  @override
  List<Object?> get props => [pdfData];
}
