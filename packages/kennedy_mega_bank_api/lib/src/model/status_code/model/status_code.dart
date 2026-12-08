//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import "package:json_annotation/json_annotation.dart";

/// 0 = started, 1 = progressing, 2 = successful, 3 = failed
enum StatusCode {
  @JsonValue(0)
  number0("0"),
  @JsonValue(1)
  number1("1"),
  @JsonValue(2)
  number2("2"),
  @JsonValue(3)
  number3("3"),
  @JsonValue(11184809)
  unknownDefaultOpenApi("11184809");

  const StatusCode(this.value);

  final String value;

  @override
  String toString() => value;
}
