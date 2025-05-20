enum StateStatus { initial, loading, success, error }

class BaseState<T> {
  BaseState({
    required this.value,
    this.status = StateStatus.initial,
    this.message = '',
    this.page = 1,
    this.hasMore,
  });

  T value;
  StateStatus status;
  String? message;
  int page;
  bool? hasMore;

  bool get isLoading => status == StateStatus.loading;
  bool get isSuccess => status == StateStatus.success;
  bool get isError => status == StateStatus.error;

  BaseState<T> copyWith({
    T? newValue,
    StateStatus? status,
    String? message,
    int? page,
    bool? hasMore,
  }) {
    return BaseState(
      value: newValue ?? this.value,
      status: status ?? this.status,
      message: message ?? this.message,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
