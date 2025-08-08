// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BondDetail _$BondDetailFromJson(Map<String, dynamic> json) {
  return _BondDetail.fromJson(json);
}

/// @nodoc
mixin _$BondDetail {
  String? get logo => throw _privateConstructorUsedError;
  String? get companyName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get isin => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  ProsAndCons? get prosAndCons => throw _privateConstructorUsedError;
  Financials? get financials => throw _privateConstructorUsedError;
  IssuerDetails? get issuerDetails => throw _privateConstructorUsedError;

  /// Serializes this BondDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BondDetailCopyWith<BondDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BondDetailCopyWith<$Res> {
  factory $BondDetailCopyWith(
    BondDetail value,
    $Res Function(BondDetail) then,
  ) = _$BondDetailCopyWithImpl<$Res, BondDetail>;
  @useResult
  $Res call({
    String? logo,
    String? companyName,
    String? description,
    String? isin,
    String? status,
    ProsAndCons? prosAndCons,
    Financials? financials,
    IssuerDetails? issuerDetails,
  });

  $ProsAndConsCopyWith<$Res>? get prosAndCons;
  $FinancialsCopyWith<$Res>? get financials;
  $IssuerDetailsCopyWith<$Res>? get issuerDetails;
}

/// @nodoc
class _$BondDetailCopyWithImpl<$Res, $Val extends BondDetail>
    implements $BondDetailCopyWith<$Res> {
  _$BondDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logo = freezed,
    Object? companyName = freezed,
    Object? description = freezed,
    Object? isin = freezed,
    Object? status = freezed,
    Object? prosAndCons = freezed,
    Object? financials = freezed,
    Object? issuerDetails = freezed,
  }) {
    return _then(
      _value.copyWith(
            logo: freezed == logo
                ? _value.logo
                : logo // ignore: cast_nullable_to_non_nullable
                      as String?,
            companyName: freezed == companyName
                ? _value.companyName
                : companyName // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            isin: freezed == isin
                ? _value.isin
                : isin // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            prosAndCons: freezed == prosAndCons
                ? _value.prosAndCons
                : prosAndCons // ignore: cast_nullable_to_non_nullable
                      as ProsAndCons?,
            financials: freezed == financials
                ? _value.financials
                : financials // ignore: cast_nullable_to_non_nullable
                      as Financials?,
            issuerDetails: freezed == issuerDetails
                ? _value.issuerDetails
                : issuerDetails // ignore: cast_nullable_to_non_nullable
                      as IssuerDetails?,
          )
          as $Val,
    );
  }

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProsAndConsCopyWith<$Res>? get prosAndCons {
    if (_value.prosAndCons == null) {
      return null;
    }

    return $ProsAndConsCopyWith<$Res>(_value.prosAndCons!, (value) {
      return _then(_value.copyWith(prosAndCons: value) as $Val);
    });
  }

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FinancialsCopyWith<$Res>? get financials {
    if (_value.financials == null) {
      return null;
    }

    return $FinancialsCopyWith<$Res>(_value.financials!, (value) {
      return _then(_value.copyWith(financials: value) as $Val);
    });
  }

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $IssuerDetailsCopyWith<$Res>? get issuerDetails {
    if (_value.issuerDetails == null) {
      return null;
    }

    return $IssuerDetailsCopyWith<$Res>(_value.issuerDetails!, (value) {
      return _then(_value.copyWith(issuerDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BondDetailImplCopyWith<$Res>
    implements $BondDetailCopyWith<$Res> {
  factory _$$BondDetailImplCopyWith(
    _$BondDetailImpl value,
    $Res Function(_$BondDetailImpl) then,
  ) = __$$BondDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? logo,
    String? companyName,
    String? description,
    String? isin,
    String? status,
    ProsAndCons? prosAndCons,
    Financials? financials,
    IssuerDetails? issuerDetails,
  });

  @override
  $ProsAndConsCopyWith<$Res>? get prosAndCons;
  @override
  $FinancialsCopyWith<$Res>? get financials;
  @override
  $IssuerDetailsCopyWith<$Res>? get issuerDetails;
}

/// @nodoc
class __$$BondDetailImplCopyWithImpl<$Res>
    extends _$BondDetailCopyWithImpl<$Res, _$BondDetailImpl>
    implements _$$BondDetailImplCopyWith<$Res> {
  __$$BondDetailImplCopyWithImpl(
    _$BondDetailImpl _value,
    $Res Function(_$BondDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logo = freezed,
    Object? companyName = freezed,
    Object? description = freezed,
    Object? isin = freezed,
    Object? status = freezed,
    Object? prosAndCons = freezed,
    Object? financials = freezed,
    Object? issuerDetails = freezed,
  }) {
    return _then(
      _$BondDetailImpl(
        logo: freezed == logo
            ? _value.logo
            : logo // ignore: cast_nullable_to_non_nullable
                  as String?,
        companyName: freezed == companyName
            ? _value.companyName
            : companyName // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        isin: freezed == isin
            ? _value.isin
            : isin // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        prosAndCons: freezed == prosAndCons
            ? _value.prosAndCons
            : prosAndCons // ignore: cast_nullable_to_non_nullable
                  as ProsAndCons?,
        financials: freezed == financials
            ? _value.financials
            : financials // ignore: cast_nullable_to_non_nullable
                  as Financials?,
        issuerDetails: freezed == issuerDetails
            ? _value.issuerDetails
            : issuerDetails // ignore: cast_nullable_to_non_nullable
                  as IssuerDetails?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BondDetailImpl implements _BondDetail {
  const _$BondDetailImpl({
    this.logo,
    this.companyName,
    this.description,
    this.isin,
    this.status,
    this.prosAndCons,
    this.financials,
    this.issuerDetails,
  });

  factory _$BondDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$BondDetailImplFromJson(json);

  @override
  final String? logo;
  @override
  final String? companyName;
  @override
  final String? description;
  @override
  final String? isin;
  @override
  final String? status;
  @override
  final ProsAndCons? prosAndCons;
  @override
  final Financials? financials;
  @override
  final IssuerDetails? issuerDetails;

  @override
  String toString() {
    return 'BondDetail(logo: $logo, companyName: $companyName, description: $description, isin: $isin, status: $status, prosAndCons: $prosAndCons, financials: $financials, issuerDetails: $issuerDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BondDetailImpl &&
            (identical(other.logo, logo) || other.logo == logo) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isin, isin) || other.isin == isin) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.prosAndCons, prosAndCons) ||
                other.prosAndCons == prosAndCons) &&
            (identical(other.financials, financials) ||
                other.financials == financials) &&
            (identical(other.issuerDetails, issuerDetails) ||
                other.issuerDetails == issuerDetails));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    logo,
    companyName,
    description,
    isin,
    status,
    prosAndCons,
    financials,
    issuerDetails,
  );

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BondDetailImplCopyWith<_$BondDetailImpl> get copyWith =>
      __$$BondDetailImplCopyWithImpl<_$BondDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BondDetailImplToJson(this);
  }
}

abstract class _BondDetail implements BondDetail {
  const factory _BondDetail({
    final String? logo,
    final String? companyName,
    final String? description,
    final String? isin,
    final String? status,
    final ProsAndCons? prosAndCons,
    final Financials? financials,
    final IssuerDetails? issuerDetails,
  }) = _$BondDetailImpl;

  factory _BondDetail.fromJson(Map<String, dynamic> json) =
      _$BondDetailImpl.fromJson;

  @override
  String? get logo;
  @override
  String? get companyName;
  @override
  String? get description;
  @override
  String? get isin;
  @override
  String? get status;
  @override
  ProsAndCons? get prosAndCons;
  @override
  Financials? get financials;
  @override
  IssuerDetails? get issuerDetails;

  /// Create a copy of BondDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BondDetailImplCopyWith<_$BondDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProsAndCons _$ProsAndConsFromJson(Map<String, dynamic> json) {
  return _ProsAndCons.fromJson(json);
}

/// @nodoc
mixin _$ProsAndCons {
  List<String>? get pros => throw _privateConstructorUsedError;
  List<String>? get cons => throw _privateConstructorUsedError;

  /// Serializes this ProsAndCons to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProsAndCons
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProsAndConsCopyWith<ProsAndCons> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProsAndConsCopyWith<$Res> {
  factory $ProsAndConsCopyWith(
    ProsAndCons value,
    $Res Function(ProsAndCons) then,
  ) = _$ProsAndConsCopyWithImpl<$Res, ProsAndCons>;
  @useResult
  $Res call({List<String>? pros, List<String>? cons});
}

/// @nodoc
class _$ProsAndConsCopyWithImpl<$Res, $Val extends ProsAndCons>
    implements $ProsAndConsCopyWith<$Res> {
  _$ProsAndConsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProsAndCons
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pros = freezed, Object? cons = freezed}) {
    return _then(
      _value.copyWith(
            pros: freezed == pros
                ? _value.pros
                : pros // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            cons: freezed == cons
                ? _value.cons
                : cons // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProsAndConsImplCopyWith<$Res>
    implements $ProsAndConsCopyWith<$Res> {
  factory _$$ProsAndConsImplCopyWith(
    _$ProsAndConsImpl value,
    $Res Function(_$ProsAndConsImpl) then,
  ) = __$$ProsAndConsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String>? pros, List<String>? cons});
}

/// @nodoc
class __$$ProsAndConsImplCopyWithImpl<$Res>
    extends _$ProsAndConsCopyWithImpl<$Res, _$ProsAndConsImpl>
    implements _$$ProsAndConsImplCopyWith<$Res> {
  __$$ProsAndConsImplCopyWithImpl(
    _$ProsAndConsImpl _value,
    $Res Function(_$ProsAndConsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProsAndCons
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pros = freezed, Object? cons = freezed}) {
    return _then(
      _$ProsAndConsImpl(
        pros: freezed == pros
            ? _value._pros
            : pros // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        cons: freezed == cons
            ? _value._cons
            : cons // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProsAndConsImpl implements _ProsAndCons {
  const _$ProsAndConsImpl({final List<String>? pros, final List<String>? cons})
    : _pros = pros,
      _cons = cons;

  factory _$ProsAndConsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProsAndConsImplFromJson(json);

  final List<String>? _pros;
  @override
  List<String>? get pros {
    final value = _pros;
    if (value == null) return null;
    if (_pros is EqualUnmodifiableListView) return _pros;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _cons;
  @override
  List<String>? get cons {
    final value = _cons;
    if (value == null) return null;
    if (_cons is EqualUnmodifiableListView) return _cons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ProsAndCons(pros: $pros, cons: $cons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProsAndConsImpl &&
            const DeepCollectionEquality().equals(other._pros, _pros) &&
            const DeepCollectionEquality().equals(other._cons, _cons));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_pros),
    const DeepCollectionEquality().hash(_cons),
  );

  /// Create a copy of ProsAndCons
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProsAndConsImplCopyWith<_$ProsAndConsImpl> get copyWith =>
      __$$ProsAndConsImplCopyWithImpl<_$ProsAndConsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProsAndConsImplToJson(this);
  }
}

abstract class _ProsAndCons implements ProsAndCons {
  const factory _ProsAndCons({
    final List<String>? pros,
    final List<String>? cons,
  }) = _$ProsAndConsImpl;

  factory _ProsAndCons.fromJson(Map<String, dynamic> json) =
      _$ProsAndConsImpl.fromJson;

  @override
  List<String>? get pros;
  @override
  List<String>? get cons;

  /// Create a copy of ProsAndCons
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProsAndConsImplCopyWith<_$ProsAndConsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Financials _$FinancialsFromJson(Map<String, dynamic> json) {
  return _Financials.fromJson(json);
}

/// @nodoc
mixin _$Financials {
  List<MonthValue>? get ebitda => throw _privateConstructorUsedError;
  List<MonthValue>? get revenue => throw _privateConstructorUsedError;

  /// Serializes this Financials to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Financials
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialsCopyWith<Financials> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialsCopyWith<$Res> {
  factory $FinancialsCopyWith(
    Financials value,
    $Res Function(Financials) then,
  ) = _$FinancialsCopyWithImpl<$Res, Financials>;
  @useResult
  $Res call({List<MonthValue>? ebitda, List<MonthValue>? revenue});
}

/// @nodoc
class _$FinancialsCopyWithImpl<$Res, $Val extends Financials>
    implements $FinancialsCopyWith<$Res> {
  _$FinancialsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Financials
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ebitda = freezed, Object? revenue = freezed}) {
    return _then(
      _value.copyWith(
            ebitda: freezed == ebitda
                ? _value.ebitda
                : ebitda // ignore: cast_nullable_to_non_nullable
                      as List<MonthValue>?,
            revenue: freezed == revenue
                ? _value.revenue
                : revenue // ignore: cast_nullable_to_non_nullable
                      as List<MonthValue>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinancialsImplCopyWith<$Res>
    implements $FinancialsCopyWith<$Res> {
  factory _$$FinancialsImplCopyWith(
    _$FinancialsImpl value,
    $Res Function(_$FinancialsImpl) then,
  ) = __$$FinancialsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<MonthValue>? ebitda, List<MonthValue>? revenue});
}

/// @nodoc
class __$$FinancialsImplCopyWithImpl<$Res>
    extends _$FinancialsCopyWithImpl<$Res, _$FinancialsImpl>
    implements _$$FinancialsImplCopyWith<$Res> {
  __$$FinancialsImplCopyWithImpl(
    _$FinancialsImpl _value,
    $Res Function(_$FinancialsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Financials
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ebitda = freezed, Object? revenue = freezed}) {
    return _then(
      _$FinancialsImpl(
        ebitda: freezed == ebitda
            ? _value._ebitda
            : ebitda // ignore: cast_nullable_to_non_nullable
                  as List<MonthValue>?,
        revenue: freezed == revenue
            ? _value._revenue
            : revenue // ignore: cast_nullable_to_non_nullable
                  as List<MonthValue>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialsImpl implements _Financials {
  const _$FinancialsImpl({
    final List<MonthValue>? ebitda,
    final List<MonthValue>? revenue,
  }) : _ebitda = ebitda,
       _revenue = revenue;

  factory _$FinancialsImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialsImplFromJson(json);

  final List<MonthValue>? _ebitda;
  @override
  List<MonthValue>? get ebitda {
    final value = _ebitda;
    if (value == null) return null;
    if (_ebitda is EqualUnmodifiableListView) return _ebitda;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<MonthValue>? _revenue;
  @override
  List<MonthValue>? get revenue {
    final value = _revenue;
    if (value == null) return null;
    if (_revenue is EqualUnmodifiableListView) return _revenue;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Financials(ebitda: $ebitda, revenue: $revenue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialsImpl &&
            const DeepCollectionEquality().equals(other._ebitda, _ebitda) &&
            const DeepCollectionEquality().equals(other._revenue, _revenue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_ebitda),
    const DeepCollectionEquality().hash(_revenue),
  );

  /// Create a copy of Financials
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialsImplCopyWith<_$FinancialsImpl> get copyWith =>
      __$$FinancialsImplCopyWithImpl<_$FinancialsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialsImplToJson(this);
  }
}

abstract class _Financials implements Financials {
  const factory _Financials({
    final List<MonthValue>? ebitda,
    final List<MonthValue>? revenue,
  }) = _$FinancialsImpl;

  factory _Financials.fromJson(Map<String, dynamic> json) =
      _$FinancialsImpl.fromJson;

  @override
  List<MonthValue>? get ebitda;
  @override
  List<MonthValue>? get revenue;

  /// Create a copy of Financials
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialsImplCopyWith<_$FinancialsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MonthValue _$MonthValueFromJson(Map<String, dynamic> json) {
  return _MonthValue.fromJson(json);
}

/// @nodoc
mixin _$MonthValue {
  String? get month => throw _privateConstructorUsedError;
  int? get value => throw _privateConstructorUsedError;

  /// Serializes this MonthValue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MonthValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MonthValueCopyWith<MonthValue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthValueCopyWith<$Res> {
  factory $MonthValueCopyWith(
    MonthValue value,
    $Res Function(MonthValue) then,
  ) = _$MonthValueCopyWithImpl<$Res, MonthValue>;
  @useResult
  $Res call({String? month, int? value});
}

/// @nodoc
class _$MonthValueCopyWithImpl<$Res, $Val extends MonthValue>
    implements $MonthValueCopyWith<$Res> {
  _$MonthValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MonthValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? month = freezed, Object? value = freezed}) {
    return _then(
      _value.copyWith(
            month: freezed == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String?,
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MonthValueImplCopyWith<$Res>
    implements $MonthValueCopyWith<$Res> {
  factory _$$MonthValueImplCopyWith(
    _$MonthValueImpl value,
    $Res Function(_$MonthValueImpl) then,
  ) = __$$MonthValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? month, int? value});
}

/// @nodoc
class __$$MonthValueImplCopyWithImpl<$Res>
    extends _$MonthValueCopyWithImpl<$Res, _$MonthValueImpl>
    implements _$$MonthValueImplCopyWith<$Res> {
  __$$MonthValueImplCopyWithImpl(
    _$MonthValueImpl _value,
    $Res Function(_$MonthValueImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MonthValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? month = freezed, Object? value = freezed}) {
    return _then(
      _$MonthValueImpl(
        month: freezed == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String?,
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthValueImpl implements _MonthValue {
  const _$MonthValueImpl({this.month, this.value});

  factory _$MonthValueImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthValueImplFromJson(json);

  @override
  final String? month;
  @override
  final int? value;

  @override
  String toString() {
    return 'MonthValue(month: $month, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthValueImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, month, value);

  /// Create a copy of MonthValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthValueImplCopyWith<_$MonthValueImpl> get copyWith =>
      __$$MonthValueImplCopyWithImpl<_$MonthValueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthValueImplToJson(this);
  }
}

abstract class _MonthValue implements MonthValue {
  const factory _MonthValue({final String? month, final int? value}) =
      _$MonthValueImpl;

  factory _MonthValue.fromJson(Map<String, dynamic> json) =
      _$MonthValueImpl.fromJson;

  @override
  String? get month;
  @override
  int? get value;

  /// Create a copy of MonthValue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MonthValueImplCopyWith<_$MonthValueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IssuerDetails _$IssuerDetailsFromJson(Map<String, dynamic> json) {
  return _IssuerDetails.fromJson(json);
}

/// @nodoc
mixin _$IssuerDetails {
  String? get issuerName => throw _privateConstructorUsedError;
  String? get typeOfIssuer => throw _privateConstructorUsedError;
  String? get sector => throw _privateConstructorUsedError;
  String? get industry => throw _privateConstructorUsedError;
  String? get issuerNature => throw _privateConstructorUsedError;
  String? get cin => throw _privateConstructorUsedError;
  String? get leadManager => throw _privateConstructorUsedError;
  String? get registrar => throw _privateConstructorUsedError;
  String? get debentureTrustee => throw _privateConstructorUsedError;

  /// Serializes this IssuerDetails to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IssuerDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IssuerDetailsCopyWith<IssuerDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IssuerDetailsCopyWith<$Res> {
  factory $IssuerDetailsCopyWith(
    IssuerDetails value,
    $Res Function(IssuerDetails) then,
  ) = _$IssuerDetailsCopyWithImpl<$Res, IssuerDetails>;
  @useResult
  $Res call({
    String? issuerName,
    String? typeOfIssuer,
    String? sector,
    String? industry,
    String? issuerNature,
    String? cin,
    String? leadManager,
    String? registrar,
    String? debentureTrustee,
  });
}

/// @nodoc
class _$IssuerDetailsCopyWithImpl<$Res, $Val extends IssuerDetails>
    implements $IssuerDetailsCopyWith<$Res> {
  _$IssuerDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IssuerDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? issuerName = freezed,
    Object? typeOfIssuer = freezed,
    Object? sector = freezed,
    Object? industry = freezed,
    Object? issuerNature = freezed,
    Object? cin = freezed,
    Object? leadManager = freezed,
    Object? registrar = freezed,
    Object? debentureTrustee = freezed,
  }) {
    return _then(
      _value.copyWith(
            issuerName: freezed == issuerName
                ? _value.issuerName
                : issuerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            typeOfIssuer: freezed == typeOfIssuer
                ? _value.typeOfIssuer
                : typeOfIssuer // ignore: cast_nullable_to_non_nullable
                      as String?,
            sector: freezed == sector
                ? _value.sector
                : sector // ignore: cast_nullable_to_non_nullable
                      as String?,
            industry: freezed == industry
                ? _value.industry
                : industry // ignore: cast_nullable_to_non_nullable
                      as String?,
            issuerNature: freezed == issuerNature
                ? _value.issuerNature
                : issuerNature // ignore: cast_nullable_to_non_nullable
                      as String?,
            cin: freezed == cin
                ? _value.cin
                : cin // ignore: cast_nullable_to_non_nullable
                      as String?,
            leadManager: freezed == leadManager
                ? _value.leadManager
                : leadManager // ignore: cast_nullable_to_non_nullable
                      as String?,
            registrar: freezed == registrar
                ? _value.registrar
                : registrar // ignore: cast_nullable_to_non_nullable
                      as String?,
            debentureTrustee: freezed == debentureTrustee
                ? _value.debentureTrustee
                : debentureTrustee // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IssuerDetailsImplCopyWith<$Res>
    implements $IssuerDetailsCopyWith<$Res> {
  factory _$$IssuerDetailsImplCopyWith(
    _$IssuerDetailsImpl value,
    $Res Function(_$IssuerDetailsImpl) then,
  ) = __$$IssuerDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? issuerName,
    String? typeOfIssuer,
    String? sector,
    String? industry,
    String? issuerNature,
    String? cin,
    String? leadManager,
    String? registrar,
    String? debentureTrustee,
  });
}

/// @nodoc
class __$$IssuerDetailsImplCopyWithImpl<$Res>
    extends _$IssuerDetailsCopyWithImpl<$Res, _$IssuerDetailsImpl>
    implements _$$IssuerDetailsImplCopyWith<$Res> {
  __$$IssuerDetailsImplCopyWithImpl(
    _$IssuerDetailsImpl _value,
    $Res Function(_$IssuerDetailsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IssuerDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? issuerName = freezed,
    Object? typeOfIssuer = freezed,
    Object? sector = freezed,
    Object? industry = freezed,
    Object? issuerNature = freezed,
    Object? cin = freezed,
    Object? leadManager = freezed,
    Object? registrar = freezed,
    Object? debentureTrustee = freezed,
  }) {
    return _then(
      _$IssuerDetailsImpl(
        issuerName: freezed == issuerName
            ? _value.issuerName
            : issuerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        typeOfIssuer: freezed == typeOfIssuer
            ? _value.typeOfIssuer
            : typeOfIssuer // ignore: cast_nullable_to_non_nullable
                  as String?,
        sector: freezed == sector
            ? _value.sector
            : sector // ignore: cast_nullable_to_non_nullable
                  as String?,
        industry: freezed == industry
            ? _value.industry
            : industry // ignore: cast_nullable_to_non_nullable
                  as String?,
        issuerNature: freezed == issuerNature
            ? _value.issuerNature
            : issuerNature // ignore: cast_nullable_to_non_nullable
                  as String?,
        cin: freezed == cin
            ? _value.cin
            : cin // ignore: cast_nullable_to_non_nullable
                  as String?,
        leadManager: freezed == leadManager
            ? _value.leadManager
            : leadManager // ignore: cast_nullable_to_non_nullable
                  as String?,
        registrar: freezed == registrar
            ? _value.registrar
            : registrar // ignore: cast_nullable_to_non_nullable
                  as String?,
        debentureTrustee: freezed == debentureTrustee
            ? _value.debentureTrustee
            : debentureTrustee // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IssuerDetailsImpl implements _IssuerDetails {
  const _$IssuerDetailsImpl({
    this.issuerName,
    this.typeOfIssuer,
    this.sector,
    this.industry,
    this.issuerNature,
    this.cin,
    this.leadManager,
    this.registrar,
    this.debentureTrustee,
  });

  factory _$IssuerDetailsImpl.fromJson(Map<String, dynamic> json) =>
      _$$IssuerDetailsImplFromJson(json);

  @override
  final String? issuerName;
  @override
  final String? typeOfIssuer;
  @override
  final String? sector;
  @override
  final String? industry;
  @override
  final String? issuerNature;
  @override
  final String? cin;
  @override
  final String? leadManager;
  @override
  final String? registrar;
  @override
  final String? debentureTrustee;

  @override
  String toString() {
    return 'IssuerDetails(issuerName: $issuerName, typeOfIssuer: $typeOfIssuer, sector: $sector, industry: $industry, issuerNature: $issuerNature, cin: $cin, leadManager: $leadManager, registrar: $registrar, debentureTrustee: $debentureTrustee)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IssuerDetailsImpl &&
            (identical(other.issuerName, issuerName) ||
                other.issuerName == issuerName) &&
            (identical(other.typeOfIssuer, typeOfIssuer) ||
                other.typeOfIssuer == typeOfIssuer) &&
            (identical(other.sector, sector) || other.sector == sector) &&
            (identical(other.industry, industry) ||
                other.industry == industry) &&
            (identical(other.issuerNature, issuerNature) ||
                other.issuerNature == issuerNature) &&
            (identical(other.cin, cin) || other.cin == cin) &&
            (identical(other.leadManager, leadManager) ||
                other.leadManager == leadManager) &&
            (identical(other.registrar, registrar) ||
                other.registrar == registrar) &&
            (identical(other.debentureTrustee, debentureTrustee) ||
                other.debentureTrustee == debentureTrustee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    issuerName,
    typeOfIssuer,
    sector,
    industry,
    issuerNature,
    cin,
    leadManager,
    registrar,
    debentureTrustee,
  );

  /// Create a copy of IssuerDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IssuerDetailsImplCopyWith<_$IssuerDetailsImpl> get copyWith =>
      __$$IssuerDetailsImplCopyWithImpl<_$IssuerDetailsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IssuerDetailsImplToJson(this);
  }
}

abstract class _IssuerDetails implements IssuerDetails {
  const factory _IssuerDetails({
    final String? issuerName,
    final String? typeOfIssuer,
    final String? sector,
    final String? industry,
    final String? issuerNature,
    final String? cin,
    final String? leadManager,
    final String? registrar,
    final String? debentureTrustee,
  }) = _$IssuerDetailsImpl;

  factory _IssuerDetails.fromJson(Map<String, dynamic> json) =
      _$IssuerDetailsImpl.fromJson;

  @override
  String? get issuerName;
  @override
  String? get typeOfIssuer;
  @override
  String? get sector;
  @override
  String? get industry;
  @override
  String? get issuerNature;
  @override
  String? get cin;
  @override
  String? get leadManager;
  @override
  String? get registrar;
  @override
  String? get debentureTrustee;

  /// Create a copy of IssuerDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IssuerDetailsImplCopyWith<_$IssuerDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
