/// Generic state every provider exposes so pages can render
/// loading / empty / error / success consistently.
enum ViewStatus { initial, loading, success, empty, error }

/// Wraps a value together with its [ViewStatus] and an optional error
/// message, so the UI layer never has to guess what to render.
class ViewState<T> {
  final ViewStatus status;
  final T? data;
  final String? errorMessage;

  const ViewState({
    this.status = ViewStatus.initial,
    this.data,
    this.errorMessage,
  });

  const ViewState.loading() : this(status: ViewStatus.loading);

  const ViewState.success(T data)
      : this(status: ViewStatus.success, data: data);

  const ViewState.empty() : this(status: ViewStatus.empty);

  const ViewState.error(String message)
      : this(status: ViewStatus.error, errorMessage: message);

  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isEmpty => status == ViewStatus.empty;
  bool get isError => status == ViewStatus.error;
}
