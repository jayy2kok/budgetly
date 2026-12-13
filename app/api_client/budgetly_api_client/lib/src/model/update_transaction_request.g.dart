// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_transaction_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateTransactionRequest extends UpdateTransactionRequest {
  @override
  final double? amount;
  @override
  final String? merchant;
  @override
  final String? description;
  @override
  final TransactionType? type;
  @override
  final String? categoryId;
  @override
  final SplitMethod? splitMethod;
  @override
  final BuiltMap<String, num>? splitConfig;
  @override
  final String? accountLast4;
  @override
  final String? bankName;
  @override
  final String? notes;
  @override
  final DateTime? transactionDate;

  factory _$UpdateTransactionRequest(
          [void Function(UpdateTransactionRequestBuilder)? updates]) =>
      (UpdateTransactionRequestBuilder()..update(updates))._build();

  _$UpdateTransactionRequest._(
      {this.amount,
      this.merchant,
      this.description,
      this.type,
      this.categoryId,
      this.splitMethod,
      this.splitConfig,
      this.accountLast4,
      this.bankName,
      this.notes,
      this.transactionDate})
      : super._();
  @override
  UpdateTransactionRequest rebuild(
          void Function(UpdateTransactionRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdateTransactionRequestBuilder toBuilder() =>
      UpdateTransactionRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateTransactionRequest &&
        amount == other.amount &&
        merchant == other.merchant &&
        description == other.description &&
        type == other.type &&
        categoryId == other.categoryId &&
        splitMethod == other.splitMethod &&
        splitConfig == other.splitConfig &&
        accountLast4 == other.accountLast4 &&
        bankName == other.bankName &&
        notes == other.notes &&
        transactionDate == other.transactionDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, merchant.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, splitMethod.hashCode);
    _$hash = $jc(_$hash, splitConfig.hashCode);
    _$hash = $jc(_$hash, accountLast4.hashCode);
    _$hash = $jc(_$hash, bankName.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, transactionDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateTransactionRequest')
          ..add('amount', amount)
          ..add('merchant', merchant)
          ..add('description', description)
          ..add('type', type)
          ..add('categoryId', categoryId)
          ..add('splitMethod', splitMethod)
          ..add('splitConfig', splitConfig)
          ..add('accountLast4', accountLast4)
          ..add('bankName', bankName)
          ..add('notes', notes)
          ..add('transactionDate', transactionDate))
        .toString();
  }
}

class UpdateTransactionRequestBuilder
    implements
        Builder<UpdateTransactionRequest, UpdateTransactionRequestBuilder> {
  _$UpdateTransactionRequest? _$v;

  double? _amount;
  double? get amount => _$this._amount;
  set amount(double? amount) => _$this._amount = amount;

  String? _merchant;
  String? get merchant => _$this._merchant;
  set merchant(String? merchant) => _$this._merchant = merchant;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  TransactionType? _type;
  TransactionType? get type => _$this._type;
  set type(TransactionType? type) => _$this._type = type;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  SplitMethod? _splitMethod;
  SplitMethod? get splitMethod => _$this._splitMethod;
  set splitMethod(SplitMethod? splitMethod) =>
      _$this._splitMethod = splitMethod;

  MapBuilder<String, num>? _splitConfig;
  MapBuilder<String, num> get splitConfig =>
      _$this._splitConfig ??= MapBuilder<String, num>();
  set splitConfig(MapBuilder<String, num>? splitConfig) =>
      _$this._splitConfig = splitConfig;

  String? _accountLast4;
  String? get accountLast4 => _$this._accountLast4;
  set accountLast4(String? accountLast4) => _$this._accountLast4 = accountLast4;

  String? _bankName;
  String? get bankName => _$this._bankName;
  set bankName(String? bankName) => _$this._bankName = bankName;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  DateTime? _transactionDate;
  DateTime? get transactionDate => _$this._transactionDate;
  set transactionDate(DateTime? transactionDate) =>
      _$this._transactionDate = transactionDate;

  UpdateTransactionRequestBuilder() {
    UpdateTransactionRequest._defaults(this);
  }

  UpdateTransactionRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _merchant = $v.merchant;
      _description = $v.description;
      _type = $v.type;
      _categoryId = $v.categoryId;
      _splitMethod = $v.splitMethod;
      _splitConfig = $v.splitConfig?.toBuilder();
      _accountLast4 = $v.accountLast4;
      _bankName = $v.bankName;
      _notes = $v.notes;
      _transactionDate = $v.transactionDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateTransactionRequest other) {
    _$v = other as _$UpdateTransactionRequest;
  }

  @override
  void update(void Function(UpdateTransactionRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateTransactionRequest build() => _build();

  _$UpdateTransactionRequest _build() {
    _$UpdateTransactionRequest _$result;
    try {
      _$result = _$v ??
          _$UpdateTransactionRequest._(
            amount: amount,
            merchant: merchant,
            description: description,
            type: type,
            categoryId: categoryId,
            splitMethod: splitMethod,
            splitConfig: _splitConfig?.build(),
            accountLast4: accountLast4,
            bankName: bankName,
            notes: notes,
            transactionDate: transactionDate,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'splitConfig';
        _splitConfig?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UpdateTransactionRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
