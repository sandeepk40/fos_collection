part of 'non_customer_visit_bloc.dart';

sealed class NonCustomerVisitState extends Equatable {
  const NonCustomerVisitState();
}

class NonCustomerVisitDataState extends NonCustomerVisitState {
  final NonCustomerVisitEntity? entity;
  final bool isSubmitEnabled;
  final bool showLoader;
  final Key? key;
  final String? errorMessage;
  final bool? success;

  const NonCustomerVisitDataState({
    this.entity,
    this.isSubmitEnabled = false,
    this.showLoader = false,
    this.key,
    this.errorMessage,
    this.success,
  });

  NonCustomerVisitDataState copyWith({
    NonCustomerVisitEntity? entity,
    bool? isSubmitEnabled,
    bool? showLoader,
    Key? key,
    String? errorMessage,
    bool? success,
  }) {
    return NonCustomerVisitDataState(
      entity: entity ?? this.entity,
      isSubmitEnabled: isSubmitEnabled ?? this.isSubmitEnabled,
      showLoader: showLoader ?? this.showLoader,
      key: key ?? this.key,
      errorMessage: errorMessage,
      success: success,
    );
  }

  @override
  List<Object?> get props => [
        entity,
        isSubmitEnabled,
        showLoader,
        key,
        errorMessage,
        success,
      ];
}
