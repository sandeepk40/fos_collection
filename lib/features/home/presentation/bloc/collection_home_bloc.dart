import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/features/accountsync/data/repository_impl/accountsync_manager_impl.dart';

part 'collection_home_event.dart';
part 'collection_home_state.dart';

class CollectionHomeBloc extends Bloc<CollectionHomeEvent, CollectionHomeState> {
  final AccountSyncManager accountSyncManager;

  CollectionHomeBloc({required this.accountSyncManager}) : super(CollectionHomeInitial()) {
    on<StartAccountSyncEvent>((event, emit) async {
      emit(CollectionHomeLoadingState());
      await accountSyncManager.startAccountSync();
      emit(CollectionHomeLoadedState());
    });
  }
}
