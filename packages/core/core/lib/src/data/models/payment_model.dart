import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_model.freezed.dart';
part 'payment_model.g.dart';

@freezed
class PaymentModel with _$PaymentModel {
  const factory PaymentModel({
    required String id,
    required String rideId,
    required String userId,
    required String method,
    required double amount,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
    String? transactionId,
    String? cardLast4,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);
}