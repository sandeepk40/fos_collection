import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:meta/meta.dart';

part 'sort_event.dart';
part 'sort_state.dart';

class SortBloc extends Bloc<SortEvent, SortState> {
  SortBloc() : super(SortInitial()) {
    on<SortEvent>((event, emit) {
      emit(SortLoadingState());
      List<SubFilterCategory> items2 =  [
      SubFilterCategory(name: "Due date (Descending)", description: ''),
          SubFilterCategory(name: "Due day (Descending)", description: ''),
      SubFilterCategory(name: "Ageing (High to Low)", description: ''),
      SubFilterCategory(name: "Total Overdue Amount (High to Low)", description: ''),
      ];
      emit(FetchedSortDataState(items2));
    });
  }
}
