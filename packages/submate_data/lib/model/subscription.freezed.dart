// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Subscription _$SubscriptionFromJson(Map<String, dynamic> json) {
  return _Subscription.fromJson(json);
}

/// @nodoc
mixin _$Subscription {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'owner_id')
  String get ownerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_name')
  String get serviceName => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'billing_day')
  int get billingDay => throw _privateConstructorUsedError;
  @JsonKey(name: 'billing_month')
  int? get billingMonth =>
      throw _privateConstructorUsedError; // 매년 결제 시 월 (1~12)
  @JsonKey(name: 'billing_cycle')
  BillingCycle get billingCycle => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'color_hex')
  String get colorHex => throw _privateConstructorUsedError;
  String? get memo => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Subscription to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionCopyWith<Subscription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionCopyWith<$Res> {
  factory $SubscriptionCopyWith(
          Subscription value, $Res Function(Subscription) then) =
      _$SubscriptionCopyWithImpl<$Res, Subscription>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'owner_id') String ownerId,
      @JsonKey(name: 'service_name') String serviceName,
      int price,
      @JsonKey(name: 'billing_day') int billingDay,
      @JsonKey(name: 'billing_month') int? billingMonth,
      @JsonKey(name: 'billing_cycle') BillingCycle billingCycle,
      String? category,
      @JsonKey(name: 'color_hex') String colorHex,
      String? memo,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class _$SubscriptionCopyWithImpl<$Res, $Val extends Subscription>
    implements $SubscriptionCopyWith<$Res> {
  _$SubscriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? serviceName = null,
    Object? price = null,
    Object? billingDay = null,
    Object? billingMonth = freezed,
    Object? billingCycle = null,
    Object? category = freezed,
    Object? colorHex = null,
    Object? memo = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      serviceName: null == serviceName
          ? _value.serviceName
          : serviceName // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      billingDay: null == billingDay
          ? _value.billingDay
          : billingDay // ignore: cast_nullable_to_non_nullable
              as int,
      billingMonth: freezed == billingMonth
          ? _value.billingMonth
          : billingMonth // ignore: cast_nullable_to_non_nullable
              as int?,
      billingCycle: null == billingCycle
          ? _value.billingCycle
          : billingCycle // ignore: cast_nullable_to_non_nullable
              as BillingCycle,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      colorHex: null == colorHex
          ? _value.colorHex
          : colorHex // ignore: cast_nullable_to_non_nullable
              as String,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionImplCopyWith<$Res>
    implements $SubscriptionCopyWith<$Res> {
  factory _$$SubscriptionImplCopyWith(
          _$SubscriptionImpl value, $Res Function(_$SubscriptionImpl) then) =
      __$$SubscriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'owner_id') String ownerId,
      @JsonKey(name: 'service_name') String serviceName,
      int price,
      @JsonKey(name: 'billing_day') int billingDay,
      @JsonKey(name: 'billing_month') int? billingMonth,
      @JsonKey(name: 'billing_cycle') BillingCycle billingCycle,
      String? category,
      @JsonKey(name: 'color_hex') String colorHex,
      String? memo,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class __$$SubscriptionImplCopyWithImpl<$Res>
    extends _$SubscriptionCopyWithImpl<$Res, _$SubscriptionImpl>
    implements _$$SubscriptionImplCopyWith<$Res> {
  __$$SubscriptionImplCopyWithImpl(
      _$SubscriptionImpl _value, $Res Function(_$SubscriptionImpl) _then)
      : super(_value, _then);

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = null,
    Object? serviceName = null,
    Object? price = null,
    Object? billingDay = null,
    Object? billingMonth = freezed,
    Object? billingCycle = null,
    Object? category = freezed,
    Object? colorHex = null,
    Object? memo = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$SubscriptionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      serviceName: null == serviceName
          ? _value.serviceName
          : serviceName // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      billingDay: null == billingDay
          ? _value.billingDay
          : billingDay // ignore: cast_nullable_to_non_nullable
              as int,
      billingMonth: freezed == billingMonth
          ? _value.billingMonth
          : billingMonth // ignore: cast_nullable_to_non_nullable
              as int?,
      billingCycle: null == billingCycle
          ? _value.billingCycle
          : billingCycle // ignore: cast_nullable_to_non_nullable
              as BillingCycle,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      colorHex: null == colorHex
          ? _value.colorHex
          : colorHex // ignore: cast_nullable_to_non_nullable
              as String,
      memo: freezed == memo
          ? _value.memo
          : memo // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionImpl implements _Subscription {
  const _$SubscriptionImpl(
      {required this.id,
      @JsonKey(name: 'owner_id') required this.ownerId,
      @JsonKey(name: 'service_name') required this.serviceName,
      required this.price,
      @JsonKey(name: 'billing_day') required this.billingDay,
      @JsonKey(name: 'billing_month') this.billingMonth,
      @JsonKey(name: 'billing_cycle') this.billingCycle = BillingCycle.monthly,
      this.category,
      @JsonKey(name: 'color_hex') this.colorHex = '#000000',
      this.memo,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$SubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'owner_id')
  final String ownerId;
  @override
  @JsonKey(name: 'service_name')
  final String serviceName;
  @override
  final int price;
  @override
  @JsonKey(name: 'billing_day')
  final int billingDay;
  @override
  @JsonKey(name: 'billing_month')
  final int? billingMonth;
// 매년 결제 시 월 (1~12)
  @override
  @JsonKey(name: 'billing_cycle')
  final BillingCycle billingCycle;
  @override
  final String? category;
  @override
  @JsonKey(name: 'color_hex')
  final String colorHex;
  @override
  final String? memo;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'Subscription(id: $id, ownerId: $ownerId, serviceName: $serviceName, price: $price, billingDay: $billingDay, billingMonth: $billingMonth, billingCycle: $billingCycle, category: $category, colorHex: $colorHex, memo: $memo, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.serviceName, serviceName) ||
                other.serviceName == serviceName) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.billingDay, billingDay) ||
                other.billingDay == billingDay) &&
            (identical(other.billingMonth, billingMonth) ||
                other.billingMonth == billingMonth) &&
            (identical(other.billingCycle, billingCycle) ||
                other.billingCycle == billingCycle) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            (identical(other.memo, memo) || other.memo == memo) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      ownerId,
      serviceName,
      price,
      billingDay,
      billingMonth,
      billingCycle,
      category,
      colorHex,
      memo,
      createdAt);

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionImplCopyWith<_$SubscriptionImpl> get copyWith =>
      __$$SubscriptionImplCopyWithImpl<_$SubscriptionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionImplToJson(
      this,
    );
  }
}

abstract class _Subscription implements Subscription {
  const factory _Subscription(
          {required final String id,
          @JsonKey(name: 'owner_id') required final String ownerId,
          @JsonKey(name: 'service_name') required final String serviceName,
          required final int price,
          @JsonKey(name: 'billing_day') required final int billingDay,
          @JsonKey(name: 'billing_month') final int? billingMonth,
          @JsonKey(name: 'billing_cycle') final BillingCycle billingCycle,
          final String? category,
          @JsonKey(name: 'color_hex') final String colorHex,
          final String? memo,
          @JsonKey(name: 'created_at') required final DateTime createdAt}) =
      _$SubscriptionImpl;

  factory _Subscription.fromJson(Map<String, dynamic> json) =
      _$SubscriptionImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'owner_id')
  String get ownerId;
  @override
  @JsonKey(name: 'service_name')
  String get serviceName;
  @override
  int get price;
  @override
  @JsonKey(name: 'billing_day')
  int get billingDay;
  @override
  @JsonKey(name: 'billing_month')
  int? get billingMonth; // 매년 결제 시 월 (1~12)
  @override
  @JsonKey(name: 'billing_cycle')
  BillingCycle get billingCycle;
  @override
  String? get category;
  @override
  @JsonKey(name: 'color_hex')
  String get colorHex;
  @override
  String? get memo;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of Subscription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionImplCopyWith<_$SubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
