// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extraction_map.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ExtractionMap extends ExtractionMap {
  @override
  final String amount;
  @override
  final String? merchant;
  @override
  final String? timestamp;
  @override
  final String? accountLast4;
  @override
  final String? type;
  @override
  final String? notes;

  factory _$ExtractionMap([void Function(ExtractionMapBuilder)? updates]) =>
      (ExtractionMapBuilder()..update(updates))._build();

  _$ExtractionMap._(
      {required this.amount,
      this.merchant,
      this.timestamp,
      this.accountLast4,
      this.type,
      this.notes})
      : super._();
  @override
  ExtractionMap rebuild(void Function(ExtractionMapBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ExtractionMapBuilder toBuilder() => ExtractionMapBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ExtractionMap &&
        amount == other.amount &&
        merchant == other.merchant &&
        timestamp == other.timestamp &&
        accountLast4 == other.accountLast4 &&
        type == other.type &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, merchant.hashCode);
    _$hash = $jc(_$hash, timestamp.hashCode);
    _$hash = $jc(_$hash, accountLast4.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ExtractionMap')
          ..add('amount', amount)
          ..add('merchant', merchant)
          ..add('timestamp', timestamp)
          ..add('accountLast4', accountLast4)
          ..add('type', type)
          ..add('notes', notes))
        .toString();
  }
}

class ExtractionMapBuilder
    implements Builder<ExtractionMap, ExtractionMapBuilder> {
  _$ExtractionMap? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _merchant;
  String? get merchant => _$this._merchant;
  set merchant(String? merchant) => _$this._merchant = merchant;

  String? _timestamp;
  String? get timestamp => _$this._timestamp;
  set timestamp(String? timestamp) => _$this._timestamp = timestamp;

  String? _accountLast4;
  String? get accountLast4 => _$this._accountLast4;
  set accountLast4(String? accountLast4) => _$this._accountLast4 = accountLast4;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  ExtractionMapBuilder() {
    ExtractionMap._defaults(this);
  }

  ExtractionMapBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _merchant = $v.merchant;
      _timestamp = $v.timestamp;
      _accountLast4 = $v.accountLast4;
      _type = $v.type;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ExtractionMap other) {
    _$v = other as _$ExtractionMap;
  }

  @override
  void update(void Function(ExtractionMapBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ExtractionMap build() => _build();

  _$ExtractionMap _build() {
    final _$result = _$v ??
        _$ExtractionMap._(
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'ExtractionMap', 'amount'),
          merchant: merchant,
          timestamp: timestamp,
          accountLast4: accountLast4,
          type: type,
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
