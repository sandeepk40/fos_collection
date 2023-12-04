
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../domain/entities/home_screen_entity.dart";

part "home_screen_event.dart";
part "home_screen_state.dart";

class HomeScreenBloc
    extends Bloc<HomeScreenEvent, HomeScreenState> {

  HomeScreenEntity? homeScreenEntity = HomeScreenEntity();

  HomeScreenBloc() :super(HomeScreenInitialState()) {
    on<GetNetworkStatus>(_getNetworkStatus);
  }

  Future<void> _getNetworkStatus(GetNetworkStatus event,
      Emitter<HomeScreenState> emit) async {
    var networkProvider = NetworkConnectivityInfo();
    homeScreenEntity =
        homeScreenEntity?.copyWith(
            isOffline: await networkProvider.isConnected(),roleCount: 1,title: "One Mahindra");
    emit(HomeScreenCompletedState(
      homeScreenEntity: homeScreenEntity!,
    ));
  }

}
