class BaseState<T> {
  BaseState({
    required this.initialState,
    this.isLoading = false,
    this.isSuccess = false,
    this.isError = false,
    this.message = '',
  });

  T initialState;
  bool? isLoading;
  bool? isSuccess;
  bool? isError;
  String? message;

  BaseState<T> copyWith(
      {T? state,
      bool? isLoading,
      bool? isError,
      bool? isSuccess,
      String? message}) {
    return BaseState(
        initialState: state ?? this.initialState,
        isLoading: isLoading ?? this.isLoading,
        isError: isError ?? this.isError,
        isSuccess: isSuccess ?? this.isSuccess,
        message: message ?? this.message);
  }
}
