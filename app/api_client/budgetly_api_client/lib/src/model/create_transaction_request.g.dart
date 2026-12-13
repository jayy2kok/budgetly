// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_transaction_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateTransactionRequest extends CreateTransactionRequest {
  @override
  final double amount;
  @override
  final String? currency;
  @override
  final String merchant;
  @override
  final String? description;
  @override
  final TransactionType type;
  @override
  final String? categoryId;
  @override
  final SourceType? sourceType;
  @override
  final String? sourceRawText;
  @override
  final String? matchedPatternId;
  @override
  final String? familyGroupId;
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
  final DateTime transactionDate;

  factory _$CreateTransactionRequest(
          [void Function(CreateTransactionRequestBuilder)? updates]) =>
      (CreateTransactionRequestBuilder()..update(updates))._build();

  _$CreateTransactionRequest._(
      {required this.amount,
      this.currency,
      required this.merchant,
      this.description,
      required this.type,
      this.categoryId,
      this.sourceType,
      this.sourceRawText,
      this.matchedPatternId,
      this.familyGroupId,
      this.splitMethod,
      this.splitConfig,
      this.accountLast4,
      this.bankName,
      this.notes,
      required this.transactionDate})
      : super._();
  @override
  CreateTransactionRequest rebuild(
          void Function(CreateTransactionRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreateTransactionRequestBuilder toBuilder() =>
      CreateTransactionRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateTransactionRequest &&
        amount == other.amount &&
        currency == other.currency &&
        merchant == other.merchant &&
        description == other.description &&
        type == other.type &&
        categoryId == other.categoryId &&
        sourceType == other.sourceType &&
        sourceRawText == other.sourceRawText &&
        matchedPatternId == other.matchedPatternId &&
        familyGroupId == other.familyGroupId &&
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
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, merchant.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, sourceType.hashCode);
    _$hash = $jc(_$hash, sourceRawText.hashCode);
    _$hash = $jc(_$hash, matchedPatternId.hashCode);
    _$hash = $jc(_$hash, familyGroupId.hashCode);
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
    return (newBuiltValueToStringHelper(r'CreateTransactionRequest')
          ..add('amount', amount)
          ..add('currency', currency)
          ..add('merchant', merchant)
          ..add('description', description)
          ..add('type', type)
          ..add('categoryId', categoryId)
          ..add('sourceType', sourceType)
          ..add('sourceRawText', sourceRawText)
          ..add('matchedPatternId', matchedPatternId)
          ..add('familyGroupId', familyGroupId)
          ..add('splitMethod', splitMethod)
          ..add('splitConfig', splitConfig)
          ..add('accountLast4', accountLast4)
          ..add('bankName', bankName)
          ..add('notes', notes)
          ..add('transactionDate', transactionDate))
        .toString();
  }
}

class CreateTransactionRequestBuilder
    implements
        Builder<CreateTransactionRequest, CreateTransactionRequestBuilder> {
  _$CreateTransactionRequest? _$v;

  double? _amount;
  double? get amount => _$this._amount;
  set amount(double? amount) => _$this._amount = amount;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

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

  SourceType? _sourceType;
  SourceType? get sourceType => _$this._sourceType;
  set sourceType(SourceType? sourceType) => _$this._sourceType = sourceType;

  String? _sourceRawText;
  String? get sourceRawText => _$this._sourceRawText;
  set sourceRawText(String? sourceRawText) =>
      _$this._sourceRawText = sourceRawText;

  String? _matchedPatternId;
  String? get matchedPatternId => _$this._matchedPatternId;
  set matchedPatternId(String? matchedPatternId) =>
      _$this._matchedPatternId = matchedPatternId;

  String? _familyGroupId;
  String? get familyGroupId => _$this._familyGroupId;
  set familyGroupId(String? familyGroupId) =>
      _$this._familyGroupId = familyGroupId;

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

  CreateTransactionRequestBuilder() {
    CreateTransactionRequest._defaults(this);
  }

  CreateTransactionRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _currency = $v.currency;
      _merchant = $v.merchant;
      _description = $v.description;
      _type = $v.type;
      _categoryId = $v.categoryId;
      _sourceType = $v.sourceType;
      _sourceRawText = $v.sourceRawText;
      _matchedPatternId = $v.matchedPatternId;
      _familyGroupId = $v.familyGroupId;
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
  void replace(CreateTransactionRequest other) {
    _$v = other as _$CreateTransactionRequest;
  }

  @override
  void update(void Function(CreateTransactionRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateTransactionRequest build() => _build();

  _$CreateTransactionRequest _build() {
    _$CreateTransactionRequest _$result;
    try {
      _$result = _$v ??
          _$CreateTransactionRequest._(
            amount: BuiltValueNullFieldError.checkNotNull(
                amount, r'CreateTransactionRequest', 'amount'),
            currency: currency,
            merchant: BuiltValueNullFieldError.checkNotNull(
                merchant, r'CreateTransactionRequest', 'merchant'),
            description: description,
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'CreateTransactionRequest', 'type'),
            categoryId: categoryId,
            sourceType: sourceType,
            sourceRawText: sourceRawText,
            matchedPatternId: matchedPatternId,
            familyGroupId: familyGroupId,
            splitMethod: splitMethod,
            splitConfig: _splitConfig?.build(),
            accountLast4: accountLast4,
            bankName: bankName,
            notes: notes,
            transactionDate: BuiltValueNullFieldError.checkNotNull(
                transactionDate,
                r'CreateTransactionRequest',
                'transactionDate'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'splitConfig';
        _splitConfig?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CreateTransactionRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
