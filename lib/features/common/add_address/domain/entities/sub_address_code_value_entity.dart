import "package:equatable/equatable.dart";

class SubAddressCodeValueEntity extends Equatable {
  final String subAddressCode;
  final String subAddressValue;

  SubAddressCodeValueEntity(
      {required this.subAddressCode, required this.subAddressValue});

  @override
  List<Object?> get props => [];
}
