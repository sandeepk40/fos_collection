import "package:equatable/equatable.dart";

class GetStatCardRequestModel with EquatableMixin {
  String hpaNumber;
  GetStatCardRequestModel({
    required this.hpaNumber,
  });

  @override
  List<Object?> get props => [hpaNumber];
}
