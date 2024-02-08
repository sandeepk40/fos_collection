class NetworkErrorHelper {
  static const String _backendError = "error";

  // static const String _apigeeErrorStatus = "ERROR";
  // static const String _frontendErrorStatus = "interceptor error";

  static bool isErrorFromBackend(String? status) => status == _backendError;

  static bool isErrorFromFrontendAndApigee(String? status) =>
      status != _backendError;

  static bool isErrorFromBackendAndApigee(String? status) =>
      status?.toLowerCase() == _backendError;
}
