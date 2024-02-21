import "package:equatable/equatable.dart";

class MappedBankDetailEntity with EquatableMixin {
  MappedBankDetailEntity({
    this.branchName,
    this.branchKey,
    this.tcCode,
  });

  String? branchName;
  String? branchKey;
  String? tcCode;

  MappedBankDetailEntity copyWith({
    String? branchName,
    String? branchKey,
    String? tcCode,
  }) {
    return MappedBankDetailEntity(
      branchName: branchName ?? this.branchName,
      branchKey: branchKey ?? this.branchKey,
      tcCode: tcCode ?? this.tcCode,
    );
  }

  @override
  List<Object?> get props => [
        branchName,
        branchKey,
        tcCode,
      ];
}
