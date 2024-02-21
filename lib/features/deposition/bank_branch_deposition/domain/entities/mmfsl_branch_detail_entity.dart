import "package:equatable/equatable.dart";

class MMFSLBranchDetailEntity with EquatableMixin {
  MMFSLBranchDetailEntity({
    this.name,
    this.code,
  });

  String? name;
  String? code;

  MMFSLBranchDetailEntity copyWith({
    String? name,
    String? code,
  }) {
    return MMFSLBranchDetailEntity(
      name: name ?? this.name,
      code: code ?? this.code,
    );
  }

  @override
  List<Object?> get props => [
        name,
        code,
      ];
}
