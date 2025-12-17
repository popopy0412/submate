// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionMember _$SubscriptionMemberFromJson(Map<String, dynamic> json) {
  return _SubscriptionMember.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionMember {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'subscription_id')
  String get subscriptionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'member_name')
  String get memberName => throw _privateConstructorUsedError;
  @JsonKey(name: 'share_amount')
  int get shareAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_paid')
  bool get isPaid => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this SubscriptionMember to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubscriptionMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubscriptionMemberCopyWith<SubscriptionMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionMemberCopyWith<$Res> {
  factory $SubscriptionMemberCopyWith(
          SubscriptionMember value, $Res Function(SubscriptionMember) then) =
      _$SubscriptionMemberCopyWithImpl<$Res, SubscriptionMember>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'subscription_id') String subscriptionId,
      @JsonKey(name: 'member_name') String memberName,
      @JsonKey(name: 'share_amount') int shareAmount,
      @JsonKey(name: 'is_paid') bool isPaid,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class _$SubscriptionMemberCopyWithImpl<$Res, $Val extends SubscriptionMember>
    implements $SubscriptionMemberCopyWith<$Res> {
  _$SubscriptionMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubscriptionMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subscriptionId = null,
    Object? memberName = null,
    Object? shareAmount = null,
    Object? isPaid = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionId: null == subscriptionId
          ? _value.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as String,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
      shareAmount: null == shareAmount
          ? _value.shareAmount
          : shareAmount // ignore: cast_nullable_to_non_nullable
              as int,
      isPaid: null == isPaid
          ? _value.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionMemberImplCopyWith<$Res>
    implements $SubscriptionMemberCopyWith<$Res> {
  factory _$$SubscriptionMemberImplCopyWith(_$SubscriptionMemberImpl value,
          $Res Function(_$SubscriptionMemberImpl) then) =
      __$$SubscriptionMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'subscription_id') String subscriptionId,
      @JsonKey(name: 'member_name') String memberName,
      @JsonKey(name: 'share_amount') int shareAmount,
      @JsonKey(name: 'is_paid') bool isPaid,
      @JsonKey(name: 'created_at') DateTime createdAt});
}

/// @nodoc
class __$$SubscriptionMemberImplCopyWithImpl<$Res>
    extends _$SubscriptionMemberCopyWithImpl<$Res, _$SubscriptionMemberImpl>
    implements _$$SubscriptionMemberImplCopyWith<$Res> {
  __$$SubscriptionMemberImplCopyWithImpl(_$SubscriptionMemberImpl _value,
      $Res Function(_$SubscriptionMemberImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubscriptionMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subscriptionId = null,
    Object? memberName = null,
    Object? shareAmount = null,
    Object? isPaid = null,
    Object? createdAt = null,
  }) {
    return _then(_$SubscriptionMemberImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      subscriptionId: null == subscriptionId
          ? _value.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as String,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
      shareAmount: null == shareAmount
          ? _value.shareAmount
          : shareAmount // ignore: cast_nullable_to_non_nullable
              as int,
      isPaid: null == isPaid
          ? _value.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubscriptionMemberImpl implements _SubscriptionMember {
  const _$SubscriptionMemberImpl(
      {required this.id,
      @JsonKey(name: 'subscription_id') required this.subscriptionId,
      @JsonKey(name: 'member_name') required this.memberName,
      @JsonKey(name: 'share_amount') required this.shareAmount,
      @JsonKey(name: 'is_paid') this.isPaid = false,
      @JsonKey(name: 'created_at') required this.createdAt});

  factory _$SubscriptionMemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionMemberImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'subscription_id')
  final String subscriptionId;
  @override
  @JsonKey(name: 'member_name')
  final String memberName;
  @override
  @JsonKey(name: 'share_amount')
  final int shareAmount;
  @override
  @JsonKey(name: 'is_paid')
  final bool isPaid;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @override
  String toString() {
    return 'SubscriptionMember(id: $id, subscriptionId: $subscriptionId, memberName: $memberName, shareAmount: $shareAmount, isPaid: $isPaid, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionMemberImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.memberName, memberName) ||
                other.memberName == memberName) &&
            (identical(other.shareAmount, shareAmount) ||
                other.shareAmount == shareAmount) &&
            (identical(other.isPaid, isPaid) || other.isPaid == isPaid) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, subscriptionId, memberName,
      shareAmount, isPaid, createdAt);

  /// Create a copy of SubscriptionMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionMemberImplCopyWith<_$SubscriptionMemberImpl> get copyWith =>
      __$$SubscriptionMemberImplCopyWithImpl<_$SubscriptionMemberImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionMemberImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionMember implements SubscriptionMember {
  const factory _SubscriptionMember(
      {required final String id,
      @JsonKey(name: 'subscription_id') required final String subscriptionId,
      @JsonKey(name: 'member_name') required final String memberName,
      @JsonKey(name: 'share_amount') required final int shareAmount,
      @JsonKey(name: 'is_paid') final bool isPaid,
      @JsonKey(name: 'created_at')
      required final DateTime createdAt}) = _$SubscriptionMemberImpl;

  factory _SubscriptionMember.fromJson(Map<String, dynamic> json) =
      _$SubscriptionMemberImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'subscription_id')
  String get subscriptionId;
  @override
  @JsonKey(name: 'member_name')
  String get memberName;
  @override
  @JsonKey(name: 'share_amount')
  int get shareAmount;
  @override
  @JsonKey(name: 'is_paid')
  bool get isPaid;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;

  /// Create a copy of SubscriptionMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubscriptionMemberImplCopyWith<_$SubscriptionMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
