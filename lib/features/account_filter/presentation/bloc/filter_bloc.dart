import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import '../../domain/entities/mainfiltercategory.dart';
import '../../domain/repositories/filter_repository.dart';
import '../../data/repository_imp/filter_repository_impl.dart';
import '../../data/datasource/filter_api_datasource_impl.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {

  late FilterRepository? filterRepository;
  List<MainFilterCategory>? result =[];
  FilterBloc([this.filterRepository]) : super(FilterInitial()) {
    filterRepository ??= FilterRepositoryImpl(FilterApiDataSourceImpl()) as FilterRepository?;

    on<FilterEvent>((event, emit) async {
      emit(FilterLoadingState());
      if(result?.isNotEmpty == true){
        emit(FetchedFilterDataState(result!));
      } else {
        result = await filterRepository?.fetchFilterData();
      }
      emit(FetchedFilterDataState(result!));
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

