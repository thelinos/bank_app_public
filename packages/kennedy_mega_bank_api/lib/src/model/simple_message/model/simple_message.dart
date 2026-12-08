import "package:freezed_annotation/freezed_annotation.dart";

part "simple_message.freezed.dart";
part "simple_message.g.dart";

@freezed
abstract class SimpleMessage with _$SimpleMessage {
  /// Returns a new [SimpleMessage] instance.
  const factory SimpleMessage({
    @JsonKey(name: "message", required: true, includeIfNull: false)
    required String message,
  }) = _SimpleMessage;

  factory SimpleMessage.fromJson(Map<String, dynamic> json) =>
      _$SimpleMessageFromJson(json);
}
