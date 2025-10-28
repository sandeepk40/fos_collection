import "package:equatable/equatable.dart";

import "../../../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../domain/entities/sme_home_screen_entity.dart";

enum SmeHomeScreenStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

abstract class SmeHomeScreenState extends Equatable {
  const SmeHomeScreenState();

  @override
  List<Object?> get props => <Object?>[];
}

class SmeHomeScreenCompletedState extends SmeHomeScreenState {
  const SmeHomeScreenCompletedState({
    this.userInfoEntity,
    this.status = SmeHomeScreenStatus.none,
    this.smeHomeScreenEntity,
    this.errorMessage = "",
  });

  final SmeHomeScreenStatus status;
  final UserInfoEntity? userInfoEntity;
  final SmeHomeScreenEntity? smeHomeScreenEntity;
  final String errorMessage;

  SmeHomeScreenCompletedState copyWith({
    UserInfoEntity? userInfoEntity,
    SmeHomeScreenStatus? status,
    SmeHomeScreenEntity? smeHomeScreenEntity,
    String? errorMessage,
  }) {
    return SmeHomeScreenCompletedState(
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      userInfoEntity: userInfoEntity ?? this.userInfoEntity,
      smeHomeScreenEntity: smeHomeScreenEntity ?? this.smeHomeScreenEntity,
    );
  }

  @override
  List<Object?> get props => <Object?>[userInfoEntity, status, errorMessage];
}
