import "package:equatable/equatable.dart";

class LinkedLoansEntity extends Equatable {
  String headerTitle;

  LinkedLoansEntity({
    required this.headerTitle,
  });

  LinkedLoansEntity copyWith({
    String? headerTitle,
  }) {
    return LinkedLoansEntity(
      headerTitle: headerTitle ?? this.headerTitle,
    );
  }

  @override
  List<Object?> get props => [
        headerTitle,
      ];
}
