import "package:equatable/equatable.dart";

class LinkedLoanEntity extends Equatable {
  String headerTitle;

  LinkedLoanEntity({
    required this.headerTitle,
  });

  LinkedLoanEntity copyWith({
    String? headerTitle,
  }) {
    return LinkedLoanEntity(
      headerTitle: headerTitle ?? this.headerTitle,
    );
  }

  @override
  List<Object?> get props => [
        headerTitle,
      ];
}
