// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Transaction extends Transaction {
  @override
  final String? id;
  @override
  final String? familyGroupId;
  @override
  final String? createdByUserId;
  @override
  final User? createdByUser;
  @override
  final String? categoryId;
  @override
  final Category? category;
  @override
  final double? amount;
  @override
  final String? currency;
  @override
  final String? merchant;
  @override
  final String? description;
  @override
  final TransactionType? type;
  @override
  final SourceType? sourceType;
  @override
  final String? sourceRawText;
  @override
  final String? matchedPatternId;
  @override
  final String? accountLast4;
  @override
  final String? bankName;
  @override
  final String? notes;
  @override
  final DateTime? transactionDate;
  @override
  final DateTime? createdAt;

  factory _$Transaction([void Function(TransactionBuilder)? updates]) =>
      (TransactionBuilder()..update(updates))._build();

  _$Transaction._(
      {this.id,
      this.familyGroupId,
      this.createdByUserId,
      this.createdByUser,
      this.categoryId,
      this.category,
      this.amount,
      this.currency,
      this.merchant,
      this.description,
      this.type,
      this.sourceType,
      this.sourceRawText,
      this.matchedPatternId,
      this.accountLast4,
      this.bankName,
      this.notes,
      this.transactionDate,
      this.createdAt})
      : super._();
  @override
  Transaction rebuild(void Function(TransactionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionBuilder toBuilder() => TransactionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Transaction &&
        id == other.id &&
        familyGroupId == other.familyGroupId &&
        createdByUserId == other.createdByUserId &&
        createdByUser == other.createdByUser &&
        categoryId == other.categoryId &&
        category == other.category &&
        amount == other.amount &&
        currency == other.currency &&
        merchant == other.merchant &&
        description == other.description &&
        type == other.type &&
        sourceType == other.sourceType &&
        sourceRawText == other.sourceRawText &&
        matchedPatternId == other.matchedPatternId &&
        accountLast4 == other.accountLast4 &&
        bankName == other.bankName &&
        notes == other.notes &&
        transactionDate == other.transactionDate &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, familyGroupId.hashCode);
    _$hash = $jc(_$hash, createdByUserId.hashCode);
    _$hash = $jc(_$hash, createdByUser.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, merchant.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, sourceType.hashCode);
    _$hash = $jc(_$hash, sourceRawText.hashCode);
    _$hash = $jc(_$hash, matchedPatternId.hashCode);
    _$hash = $jc(_$hash, accountLast4.hashCode);
    _$hash = $jc(_$hash, bankName.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, transactionDate.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Transaction')
          ..add('id', id)
          ..add('familyGroupId', familyGroupId)
          ..add('createdByUserId', createdByUserId)
          ..add('createdByUser', createdByUser)
          ..add('categoryId', categoryId)
          ..add('category', category)
          ..add('amount', amount)
          ..add('currency', currency)
          ..add('merchant', merchant)
          ..add('description', description)
          ..add('type', type)
          ..add('sourceType', sourceType)
          ..add('sourceRawText', sourceRawText)
          ..add('matchedPatternId', matchedPatternId)
          ..add('accountLast4', accountLast4)
          ..add('bankName', bankName)
          ..add('notes', notes)
          ..add('transactionDate', transactionDate)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class TransactionBuilder implements Builder<Transaction, TransactionBuilder> {
  _$Transaction? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _familyGroupId;
  String? get familyGroupId => _$this._familyGroupId;
  set familyGroupId(String? familyGroupId) =>
      _$this._familyGroupId = familyGroupId;

  String? _createdByUserId;
  String? get createdByUserId => _$this._createdByUserId;
  set createdByUserId(String? createdByUserId) =>
      _$this._createdByUserId = createdByUserId;

  UserBuilder? _createdByUser;
  UserBuilder get createdByUser => _$this._createdByUser ??= UserBuilder();
  set createdByUser(UserBuilder? createdByUser) =>
      _$this._createdByUser = createdByUser;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  CategoryBuilder? _category;
  CategoryBuilder get category => _$this._category ??= CategoryBuilder();
  set category(CategoryBuilder? category) => _$this._category = category;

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

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  TransactionBuilder() {
    Transaction._defaults(this);
  }

  TransactionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _familyGroupId = $v.familyGroupId;
      _createdByUserId = $v.createdByUserId;
      _createdByUser = $v.createdByUser?.toBuilder();
      _categoryId = $v.categoryId;
      _category = $v.category?.toBuilder();
      _amount = $v.amount;
      _currency = $v.currency;
      _merchant = $v.merchant;
      _description = $v.description;
      _type = $v.type;
      _sourceType = $v.sourceType;
      _sourceRawText = $v.sourceRawText;
      _matchedPatternId = $v.matchedPatternId;
      _accountLast4 = $v.accountLast4;
      _bankName = $v.bankName;
      _notes = $v.notes;
      _transactionDate = $v.transactionDate;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Transaction other) {
    _$v = other as _$Transaction;
  }

  @override
  void update(void Function(TransactionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Transaction build() => _build();

  _$Transaction _build() {
    _$Transaction _$result;
    try {
      _$result = _$v ??
          _$Transaction._(
            id: id,
            familyGroupId: familyGroupId,
            createdByUserId: createdByUserId,
            createdByUser: _createdByUser?.build(),
            categoryId: categoryId,
            category: _category?.build(),
            amount: amount,
            currency: currency,
            merchant: merchant,
            description: description,
            type: type,
            sourceType: sourceType,
            sourceRawText: sourceRawText,
            matchedPatternId: matchedPatternId,
            accountLast4: accountLast4,
            bankName: bankName,
            notes: notes,
            transactionDate: transactionDate,
            createdAt: createdAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'createdByUser';
        _createdByUser?.build();

        _$failedField = 'category';
        _category?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Transaction', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
