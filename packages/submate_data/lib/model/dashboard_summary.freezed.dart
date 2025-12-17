// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardSummary _$DashboardSummaryFromJson(Map<String, dynamic> json) {
  return _DashboardSummary.fromJson(json);
}

/// @nodoc
mixin _$DashboardSummary {
  @JsonKey(name: 'total_monthly_expense')
  int get totalMonthlyExpense => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_expenses')
  Map<String, int> get categoryExpenses => throw _privateConstructorUsedError;

  /// Serializes this DashboardSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardSummaryCopyWith<DashboardSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardSummaryCopyWith<$Res> {
  factory $DashboardSummaryCopyWith(
          DashboardSummary value, $Res Function(DashboardSummary) then) =
      _$DashboardSummaryCopyWithImpl<$Res, DashboardSummary>;
  @useResult
  $Res call(
      {@JsonKey(name: 'total_monthly_expense') int totalMonthlyExpense,
      @JsonKey(name: 'category_expenses') Map<String, int> categoryExpenses});
}

/// @nodoc
class _$DashboardSummaryCopyWithImpl<$Res, $Val extends DashboardSummary>
    implements $DashboardSummaryCopyWith<$Res> {
  _$DashboardSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalMonthlyExpense = null,
    Object? categoryExpenses = null,
  }) {
    return _then(_value.copyWith(
      totalMonthlyExpense: null == totalMonthlyExpense
          ? _value.totalMonthlyExpense
          : totalMonthlyExpense // ignore: cast_nullable_to_non_nullable
              as int,
      categoryExpenses: null == categoryExpenses
          ? _value.categoryExpenses
          : categoryExpenses // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardSummaryImplCopyWith<$Res>
    implements $DashboardSummaryCopyWith<$Res> {
  factory _$$DashboardSummaryImplCopyWith(_$DashboardSummaryImpl value,
          $Res Function(_$DashboardSummaryImpl) then) =
      __$$DashboardSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'total_monthly_expense') int totalMonthlyExpense,
      @JsonKey(name: 'category_expenses') Map<String, int> categoryExpenses});
}

/// @nodoc
class __$$DashboardSummaryImplCopyWithImpl<$Res>
    extends _$DashboardSummaryCopyWithImpl<$Res, _$DashboardSummaryImpl>
    implements _$$DashboardSummaryImplCopyWith<$Res> {
  __$$DashboardSummaryImplCopyWithImpl(_$DashboardSummaryImpl _value,
      $Res Function(_$DashboardSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalMonthlyExpense = null,
    Object? categoryExpenses = null,
  }) {
    return _then(_$DashboardSummaryImpl(
      totalMonthlyExpense: null == totalMonthlyExpense
          ? _value.totalMonthlyExpense
          : totalMonthlyExpense // ignore: cast_nullable_to_non_nullable
              as int,
      categoryExpenses: null == categoryExpenses
          ? _value._categoryExpenses
          : categoryExpenses // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardSummaryImpl implements _DashboardSummary {
  const _$DashboardSummaryImpl(
      {@JsonKey(name: 'total_monthly_expense')
      required this.totalMonthlyExpense,
      @JsonKey(name: 'category_expenses')
      required final Map<String, int> categoryExpenses})
      : _categoryExpenses = categoryExpenses;

  factory _$DashboardSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardSummaryImplFromJson(json);

  @override
  @JsonKey(name: 'total_monthly_expense')
  final int totalMonthlyExpense;
  final Map<String, int> _categoryExpenses;
  @override
  @JsonKey(name: 'category_expenses')
  Map<String, int> get categoryExpenses {
    if (_categoryExpenses is EqualUnmodifiableMapView) return _categoryExpenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_categoryExpenses);
  }

  @override
  String toString() {
    return 'DashboardSummary(totalMonthlyExpense: $totalMonthlyExpense, categoryExpenses: $categoryExpenses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardSummaryImpl &&
            (identical(other.totalMonthlyExpense, totalMonthlyExpense) ||
                other.totalMonthlyExpense == totalMonthlyExpense) &&
            const DeepCollectionEquality()
                .equals(other._categoryExpenses, _categoryExpenses));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalMonthlyExpense,
      const DeepCollectionEquality().hash(_categoryExpenses));

  /// Create a copy of DashboardSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardSummaryImplCopyWith<_$DashboardSummaryImpl> get copyWith =>
      __$$DashboardSummaryImplCopyWithImpl<_$DashboardSummaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardSummaryImplToJson(
      this,
    );
  }
}

abstract class _DashboardSummary implements DashboardSummary {
  const factory _DashboardSummary(
          {@JsonKey(name: 'total_monthly_expense')
          required final int totalMonthlyExpense,
          @JsonKey(name: 'category_expenses')
          required final Map<String, int> categoryExpenses}) =
      _$DashboardSummaryImpl;

  factory _DashboardSummary.fromJson(Map<String, dynamic> json) =
      _$DashboardSummaryImpl.fromJson;

  @override
  @JsonKey(name: 'total_monthly_expense')
  int get totalMonthlyExpense;
  @override
  @JsonKey(name: 'category_expenses')
  Map<String, int> get categoryExpenses;

  /// Create a copy of DashboardSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardSummaryImplCopyWith<_$DashboardSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
