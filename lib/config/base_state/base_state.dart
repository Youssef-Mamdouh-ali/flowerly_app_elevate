import 'package:equatable/equatable.dart';

class _Undefined {
  const _Undefined();
}

const _undefined = _Undefined();

class BaseState<T> extends Equatable {
  final bool isLoading;
  final String? errMsg;
  final T? data;

  const BaseState({this.isLoading = false, this.errMsg, this.data});

  BaseState<T> copyWith({
    bool? isLoading,
    Object? errMsg = _undefined,
    Object? data = _undefined,
  }) {
    return BaseState<T>(
      isLoading: isLoading ?? this.isLoading,
      errMsg: identical(errMsg, _undefined) ? this.errMsg : errMsg as String?,
      data: identical(data, _undefined) ? this.data : data as T?,
    );
  }

  @override
  List<Object?> get props => [isLoading, errMsg, data];
}
