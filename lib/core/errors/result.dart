sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get valueOrNull => switch (this) {
        Success(:final value) => value,
        Failure() => null,
      };

  String? get errorOrNull => switch (this) {
        Success() => null,
        Failure(:final message) => message,
      };

  R when<R>({
    required R Function(T value) success,
    required R Function(String message, String? code) failure,
  }) =>
      switch (this) {
        Success(:final value) => success(value),
        Failure(:final message, :final code) => failure(message, code),
      };

  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(String message, String? code) onFailure,
  }) =>
      when(success: onSuccess, failure: onFailure);
}

final class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

final class Failure<T> extends Result<T> {
  final String message;
  final String? code;
  const Failure(this.message, [this.code]);
}

extension ResultExtension<T> on Result<T> {
  Result<R> map<R>(R Function(T value) mapper) => switch (this) {
        Success(:final value) => Success(mapper(value)),
        Failure(:final message, :final code) => Failure(message, code),
      };

  Future<Result<R>> mapAsync<R>(Future<R> Function(T value) mapper) async =>
      switch (this) {
        Success(:final value) => Success(await mapper(value)),
        Failure(:final message, :final code) => Failure(message, code),
      };
}
