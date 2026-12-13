//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'parse_source.g.dart';

class ParseSource extends EnumClass {

  @BuiltValueEnumConst(wireName: r'REGEX_LOCAL')
  static const ParseSource REGEX_LOCAL = _$REGEX_LOCAL;
  @BuiltValueEnumConst(wireName: r'LLM_SERVER')
  static const ParseSource LLM_SERVER = _$LLM_SERVER;
  @BuiltValueEnumConst(wireName: r'MANUAL')
  static const ParseSource MANUAL = _$MANUAL;

  static Serializer<ParseSource> get serializer => _$parseSourceSerializer;

  const ParseSource._(String name): super(name);

  static BuiltSet<ParseSource> get values => _$values;
  static ParseSource valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ParseSourceMixin = Object with _$ParseSourceMixin;

