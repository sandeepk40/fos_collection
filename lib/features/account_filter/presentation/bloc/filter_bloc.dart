import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fos_collection/features/account_filter/data/datasource/remote/filters_remote_datasource.dart';
import 'package:meta/meta.dart';
import '../../data/datasource/local/filters_db_datasource.dart';
import '../../domain/entities/mainfiltercategory.dart';
import '../../domain/repositories/filter_repository.dart';
import '../../data/repository_imp/filter_repository_impl.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {

  late FilterRepository filterRepository;
  List<MainFilterCategory>? result =[];
  FilterBloc([FilterRepository? filterRepositoryObject]) : super(FilterInitial()) {
    filterRepository = filterRepositoryObject ?? FilterRepositoryImpl(FiltersDataSourceImpl(), FiltersDbDataSourceImpl());

    on<FilterEvent>((event, emit) async {
      emit(FilterLoadingState());
      List<MainFilterCategory> result = await filterRepository.fetchFilterData();
      emit(FetchedFilterDataState(result));
    });
  }
  @override
  Stream<FetchedFilterDataState> mapEventToState(FilterEvent event) async* {
    if (event is FilterAppliedEvent) {
      yield* _mapGetInputEventToState(event);
    }
  }

  Stream<FetchedFilterDataState> _mapGetInputEventToState(FilterAppliedEvent event) async* {

    yield FetchedFilterDataState(event.filterData);
  }
}