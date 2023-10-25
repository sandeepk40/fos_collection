import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/repository/allocated_accountsync_manager.dart';

part 'collection_home_event.dart';
part 'collection_home_state.dart';

class CollectionHomeBloc extends Bloc<CollectionHomeEvent, CollectionHomeState> {
  final AllocatedAccountSyncManager accountSyncManager;

  CollectionHomeBloc({required this.accountSyncManager}) : super(CollectionHomeInitial()) {
    on<StartAccountSyncEvent>((event, emit) async {
      emit(CollectionHomeLoadingState());
      await accountSyncManager.startAccountSync();
      emit(CollectionHomeLoadedState());
    });
  }
}
