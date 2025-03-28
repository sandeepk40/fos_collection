// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_allocated_account_api.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element

class _FocusAllocatedAccountApi implements FocusAllocatedAccountApi {
  _FocusAllocatedAccountApi(
    this._dio, {
    this.baseUrl,
    this.errorLogger,
  });

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    DateTime? lastSyncDate,
    int? pageNumber,
    int? pageSize,
    String? collectionStatus,
    String? ageing,
    String? filterByFE,
    String? rollRate,
    String? focusFlag,
    String? actions,
    String? frequencyOfPayments,
    String? riskRating,
    String? sortBy,
    String? sortOrder,
    String? calendarDate,
    String? searchText,
    bool? globalSearch,
    String? supervisorReferred,
    bool? isStage3contract,
    bool? isAgeing1FF,
    bool? isAgeing2FF,
    bool? isAgeing3FF,
    bool? isAgeing412FF,
    bool? isLastCurrentMonthUnpaid,
    String? repoStock,
    String? userDateId,
    bool? is3BrokenPTP,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'lastSynchDate': lastSyncDate?.toIso8601String(),
      r'pageNumber': pageNumber,
      r'pageSize': pageSize,
      r'collectionStatus': collectionStatus,
      r'ageing': ageing,
      r'filterByFE': filterByFE,
      r'rollRate': rollRate,
      r'focusFlag': focusFlag,
      r'actions': actions,
      r'frequencyOfPayments': frequencyOfPayments,
      r'riskRating': riskRating,
      r'sortBy': sortBy,
      r'sortOrder': sortOrder,
      r'calendarDate': calendarDate,
      r'searchText': searchText,
      r'globalSearch': globalSearch,
      r'supervisorReferred': supervisorReferred,
      r'isStage3contract': isStage3contract,
      r'isAgeing1FF': isAgeing1FF,
      r'isAgeing2FF': isAgeing2FF,
      r'isAgeing3FF': isAgeing3FF,
      r'isAgeing412FF': isAgeing412FF,
      r'isLastCurrentMonthUnpaid': isLastCurrentMonthUnpaid,
      r'status': repoStock,
      r'feSapCode': userDateId,
      r'is3BrokenPTP': is3BrokenPTP,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<AllocatedAccountRespModel>(Options(
      method: 'GET',
      headers: _headers,
      extra: _extra,
    )
        .compose(
          _dio.options,
          'account/focused-allocated-accounts',
          queryParameters: queryParameters,
          data: _data,
        )
        .copyWith(
            baseUrl: _combineBaseUrls(
          _dio.options.baseUrl,
          baseUrl,
        )));
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AllocatedAccountRespModel _value;
    try {
      _value = AllocatedAccountRespModel.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
