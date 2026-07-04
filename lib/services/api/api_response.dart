abstract class ApiResponse<T> {}

class ApiSuccess<T> extends ApiResponse<T> {
  final T data;
  ApiSuccess(this.data);
}

class ApiError<T> extends ApiResponse<T> {
  final int? statusCode;
  final String message;
  ApiError({required this.message, this.statusCode});
}
