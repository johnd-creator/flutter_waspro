// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) {
  return LoginRequestData.fromJson(json);
}

/// @nodoc
mixin _$LoginRequest {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginRequestCopyWith<LoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginRequestCopyWith<$Res> {
  factory $LoginRequestCopyWith(
          LoginRequest value, $Res Function(LoginRequest) then) =
      _$LoginRequestCopyWithImpl<$Res, LoginRequest>;
  @useResult
  $Res call({String email, String password, String deviceName});
}

/// @nodoc
class _$LoginRequestCopyWithImpl<$Res, $Val extends LoginRequest>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? deviceName = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginRequestDataImplCopyWith<$Res>
    implements $LoginRequestCopyWith<$Res> {
  factory _$$LoginRequestDataImplCopyWith(_$LoginRequestDataImpl value,
          $Res Function(_$LoginRequestDataImpl) then) =
      __$$LoginRequestDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String password, String deviceName});
}

/// @nodoc
class __$$LoginRequestDataImplCopyWithImpl<$Res>
    extends _$LoginRequestCopyWithImpl<$Res, _$LoginRequestDataImpl>
    implements _$$LoginRequestDataImplCopyWith<$Res> {
  __$$LoginRequestDataImplCopyWithImpl(_$LoginRequestDataImpl _value,
      $Res Function(_$LoginRequestDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? deviceName = null,
  }) {
    return _then(_$LoginRequestDataImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginRequestDataImpl implements LoginRequestData {
  const _$LoginRequestDataImpl(
      {required this.email,
      required this.password,
      this.deviceName = 'flutter-mobile'});

  factory _$LoginRequestDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginRequestDataImplFromJson(json);

  @override
  final String email;
  @override
  final String password;
  @override
  @JsonKey()
  final String deviceName;

  @override
  String toString() {
    return 'LoginRequest(email: $email, password: $password, deviceName: $deviceName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequestDataImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, email, password, deviceName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequestDataImplCopyWith<_$LoginRequestDataImpl> get copyWith =>
      __$$LoginRequestDataImplCopyWithImpl<_$LoginRequestDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginRequestDataImplToJson(
      this,
    );
  }
}

abstract class LoginRequestData implements LoginRequest {
  const factory LoginRequestData(
      {required final String email,
      required final String password,
      final String deviceName}) = _$LoginRequestDataImpl;

  factory LoginRequestData.fromJson(Map<String, dynamic> json) =
      _$LoginRequestDataImpl.fromJson;

  @override
  String get email;
  @override
  String get password;
  @override
  String get deviceName;
  @override
  @JsonKey(ignore: true)
  _$$LoginRequestDataImplCopyWith<_$LoginRequestDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) {
  return LoginResponseData.fromJson(json);
}

/// @nodoc
mixin _$LoginResponse {
  @JsonKey(name: 'token_type')
  String get tokenType => throw _privateConstructorUsedError;
  @JsonKey(name: 'token')
  String get accessToken => throw _privateConstructorUsedError;
  AuthContext get context => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResponseCopyWith<LoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseCopyWith<$Res> {
  factory $LoginResponseCopyWith(
          LoginResponse value, $Res Function(LoginResponse) then) =
      _$LoginResponseCopyWithImpl<$Res, LoginResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'token_type') String tokenType,
      @JsonKey(name: 'token') String accessToken,
      AuthContext context});

  $AuthContextCopyWith<$Res> get context;
}

/// @nodoc
class _$LoginResponseCopyWithImpl<$Res, $Val extends LoginResponse>
    implements $LoginResponseCopyWith<$Res> {
  _$LoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tokenType = null,
    Object? accessToken = null,
    Object? context = null,
  }) {
    return _then(_value.copyWith(
      tokenType: null == tokenType
          ? _value.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      context: null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as AuthContext,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AuthContextCopyWith<$Res> get context {
    return $AuthContextCopyWith<$Res>(_value.context, (value) {
      return _then(_value.copyWith(context: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginResponseDataImplCopyWith<$Res>
    implements $LoginResponseCopyWith<$Res> {
  factory _$$LoginResponseDataImplCopyWith(_$LoginResponseDataImpl value,
          $Res Function(_$LoginResponseDataImpl) then) =
      __$$LoginResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'token_type') String tokenType,
      @JsonKey(name: 'token') String accessToken,
      AuthContext context});

  @override
  $AuthContextCopyWith<$Res> get context;
}

/// @nodoc
class __$$LoginResponseDataImplCopyWithImpl<$Res>
    extends _$LoginResponseCopyWithImpl<$Res, _$LoginResponseDataImpl>
    implements _$$LoginResponseDataImplCopyWith<$Res> {
  __$$LoginResponseDataImplCopyWithImpl(_$LoginResponseDataImpl _value,
      $Res Function(_$LoginResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tokenType = null,
    Object? accessToken = null,
    Object? context = null,
  }) {
    return _then(_$LoginResponseDataImpl(
      tokenType: null == tokenType
          ? _value.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      context: null == context
          ? _value.context
          : context // ignore: cast_nullable_to_non_nullable
              as AuthContext,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginResponseDataImpl implements LoginResponseData {
  const _$LoginResponseDataImpl(
      {@JsonKey(name: 'token_type') required this.tokenType,
      @JsonKey(name: 'token') required this.accessToken,
      required this.context});

  factory _$LoginResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseDataImplFromJson(json);

  @override
  @JsonKey(name: 'token_type')
  final String tokenType;
  @override
  @JsonKey(name: 'token')
  final String accessToken;
  @override
  final AuthContext context;

  @override
  String toString() {
    return 'LoginResponse(tokenType: $tokenType, accessToken: $accessToken, context: $context)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseDataImpl &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.context, context) || other.context == context));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, tokenType, accessToken, context);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseDataImplCopyWith<_$LoginResponseDataImpl> get copyWith =>
      __$$LoginResponseDataImplCopyWithImpl<_$LoginResponseDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseDataImplToJson(
      this,
    );
  }
}

abstract class LoginResponseData implements LoginResponse {
  const factory LoginResponseData(
      {@JsonKey(name: 'token_type') required final String tokenType,
      @JsonKey(name: 'token') required final String accessToken,
      required final AuthContext context}) = _$LoginResponseDataImpl;

  factory LoginResponseData.fromJson(Map<String, dynamic> json) =
      _$LoginResponseDataImpl.fromJson;

  @override
  @JsonKey(name: 'token_type')
  String get tokenType;
  @override
  @JsonKey(name: 'token')
  String get accessToken;
  @override
  AuthContext get context;
  @override
  @JsonKey(ignore: true)
  _$$LoginResponseDataImplCopyWith<_$LoginResponseDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuthContext _$AuthContextFromJson(Map<String, dynamic> json) {
  return AuthContextData.fromJson(json);
}

/// @nodoc
mixin _$AuthContext {
  User get user => throw _privateConstructorUsedError;
  Organization? get organization => throw _privateConstructorUsedError;
  Role? get role => throw _privateConstructorUsedError;
  List<String> get permissions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuthContextCopyWith<AuthContext> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthContextCopyWith<$Res> {
  factory $AuthContextCopyWith(
          AuthContext value, $Res Function(AuthContext) then) =
      _$AuthContextCopyWithImpl<$Res, AuthContext>;
  @useResult
  $Res call(
      {User user,
      Organization? organization,
      Role? role,
      List<String> permissions});

  $UserCopyWith<$Res> get user;
  $OrganizationCopyWith<$Res>? get organization;
  $RoleCopyWith<$Res>? get role;
}

/// @nodoc
class _$AuthContextCopyWithImpl<$Res, $Val extends AuthContext>
    implements $AuthContextCopyWith<$Res> {
  _$AuthContextCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? organization = freezed,
    Object? role = freezed,
    Object? permissions = null,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      organization: freezed == organization
          ? _value.organization
          : organization // ignore: cast_nullable_to_non_nullable
              as Organization?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as Role?,
      permissions: null == permissions
          ? _value.permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $OrganizationCopyWith<$Res>? get organization {
    if (_value.organization == null) {
      return null;
    }

    return $OrganizationCopyWith<$Res>(_value.organization!, (value) {
      return _then(_value.copyWith(organization: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $RoleCopyWith<$Res>? get role {
    if (_value.role == null) {
      return null;
    }

    return $RoleCopyWith<$Res>(_value.role!, (value) {
      return _then(_value.copyWith(role: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthContextDataImplCopyWith<$Res>
    implements $AuthContextCopyWith<$Res> {
  factory _$$AuthContextDataImplCopyWith(_$AuthContextDataImpl value,
          $Res Function(_$AuthContextDataImpl) then) =
      __$$AuthContextDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {User user,
      Organization? organization,
      Role? role,
      List<String> permissions});

  @override
  $UserCopyWith<$Res> get user;
  @override
  $OrganizationCopyWith<$Res>? get organization;
  @override
  $RoleCopyWith<$Res>? get role;
}

/// @nodoc
class __$$AuthContextDataImplCopyWithImpl<$Res>
    extends _$AuthContextCopyWithImpl<$Res, _$AuthContextDataImpl>
    implements _$$AuthContextDataImplCopyWith<$Res> {
  __$$AuthContextDataImplCopyWithImpl(
      _$AuthContextDataImpl _value, $Res Function(_$AuthContextDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? organization = freezed,
    Object? role = freezed,
    Object? permissions = null,
  }) {
    return _then(_$AuthContextDataImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      organization: freezed == organization
          ? _value.organization
          : organization // ignore: cast_nullable_to_non_nullable
              as Organization?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as Role?,
      permissions: null == permissions
          ? _value._permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthContextDataImpl implements AuthContextData {
  const _$AuthContextDataImpl(
      {required this.user,
      this.organization,
      this.role,
      required final List<String> permissions})
      : _permissions = permissions;

  factory _$AuthContextDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthContextDataImplFromJson(json);

  @override
  final User user;
  @override
  final Organization? organization;
  @override
  final Role? role;
  final List<String> _permissions;
  @override
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  @override
  String toString() {
    return 'AuthContext(user: $user, organization: $organization, role: $role, permissions: $permissions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthContextDataImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.organization, organization) ||
                other.organization == organization) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality()
                .equals(other._permissions, _permissions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, user, organization, role,
      const DeepCollectionEquality().hash(_permissions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthContextDataImplCopyWith<_$AuthContextDataImpl> get copyWith =>
      __$$AuthContextDataImplCopyWithImpl<_$AuthContextDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthContextDataImplToJson(
      this,
    );
  }
}

abstract class AuthContextData implements AuthContext {
  const factory AuthContextData(
      {required final User user,
      final Organization? organization,
      final Role? role,
      required final List<String> permissions}) = _$AuthContextDataImpl;

  factory AuthContextData.fromJson(Map<String, dynamic> json) =
      _$AuthContextDataImpl.fromJson;

  @override
  User get user;
  @override
  Organization? get organization;
  @override
  Role? get role;
  @override
  List<String> get permissions;
  @override
  @JsonKey(ignore: true)
  _$$AuthContextDataImplCopyWith<_$AuthContextDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return UserData.fromJson(json);
}

/// @nodoc
mixin _$User {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({String id, String name, String email, String? avatar});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? avatar = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserDataImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserDataImplCopyWith(
          _$UserDataImpl value, $Res Function(_$UserDataImpl) then) =
      __$$UserDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String email, String? avatar});
}

/// @nodoc
class __$$UserDataImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserDataImpl>
    implements _$$UserDataImplCopyWith<$Res> {
  __$$UserDataImplCopyWithImpl(
      _$UserDataImpl _value, $Res Function(_$UserDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? avatar = freezed,
  }) {
    return _then(_$UserDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserDataImpl implements UserData {
  const _$UserDataImpl(
      {required this.id, required this.name, required this.email, this.avatar});

  factory _$UserDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String email;
  @override
  final String? avatar;

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, avatar: $avatar)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.avatar, avatar) || other.avatar == avatar));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, email, avatar);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDataImplCopyWith<_$UserDataImpl> get copyWith =>
      __$$UserDataImplCopyWithImpl<_$UserDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserDataImplToJson(
      this,
    );
  }
}

abstract class UserData implements User {
  const factory UserData(
      {required final String id,
      required final String name,
      required final String email,
      final String? avatar}) = _$UserDataImpl;

  factory UserData.fromJson(Map<String, dynamic> json) =
      _$UserDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get email;
  @override
  String? get avatar;
  @override
  @JsonKey(ignore: true)
  _$$UserDataImplCopyWith<_$UserDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Organization _$OrganizationFromJson(Map<String, dynamic> json) {
  return OrganizationData.fromJson(json);
}

/// @nodoc
mixin _$Organization {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrganizationCopyWith<Organization> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrganizationCopyWith<$Res> {
  factory $OrganizationCopyWith(
          Organization value, $Res Function(Organization) then) =
      _$OrganizationCopyWithImpl<$Res, Organization>;
  @useResult
  $Res call({String id, String name, String code});
}

/// @nodoc
class _$OrganizationCopyWithImpl<$Res, $Val extends Organization>
    implements $OrganizationCopyWith<$Res> {
  _$OrganizationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrganizationDataImplCopyWith<$Res>
    implements $OrganizationCopyWith<$Res> {
  factory _$$OrganizationDataImplCopyWith(_$OrganizationDataImpl value,
          $Res Function(_$OrganizationDataImpl) then) =
      __$$OrganizationDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String code});
}

/// @nodoc
class __$$OrganizationDataImplCopyWithImpl<$Res>
    extends _$OrganizationCopyWithImpl<$Res, _$OrganizationDataImpl>
    implements _$$OrganizationDataImplCopyWith<$Res> {
  __$$OrganizationDataImplCopyWithImpl(_$OrganizationDataImpl _value,
      $Res Function(_$OrganizationDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_$OrganizationDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrganizationDataImpl implements OrganizationData {
  const _$OrganizationDataImpl(
      {required this.id, required this.name, required this.code});

  factory _$OrganizationDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrganizationDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;

  @override
  String toString() {
    return 'Organization(id: $id, name: $name, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrganizationDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrganizationDataImplCopyWith<_$OrganizationDataImpl> get copyWith =>
      __$$OrganizationDataImplCopyWithImpl<_$OrganizationDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrganizationDataImplToJson(
      this,
    );
  }
}

abstract class OrganizationData implements Organization {
  const factory OrganizationData(
      {required final String id,
      required final String name,
      required final String code}) = _$OrganizationDataImpl;

  factory OrganizationData.fromJson(Map<String, dynamic> json) =
      _$OrganizationDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$OrganizationDataImplCopyWith<_$OrganizationDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Role _$RoleFromJson(Map<String, dynamic> json) {
  return RoleData.fromJson(json);
}

/// @nodoc
mixin _$Role {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RoleCopyWith<Role> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoleCopyWith<$Res> {
  factory $RoleCopyWith(Role value, $Res Function(Role) then) =
      _$RoleCopyWithImpl<$Res, Role>;
  @useResult
  $Res call({String id, String name, String slug});
}

/// @nodoc
class _$RoleCopyWithImpl<$Res, $Val extends Role>
    implements $RoleCopyWith<$Res> {
  _$RoleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      slug: null == slug
          ? _value.slug
          : slug // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoleDataImplCopyWith<$Res> implements $RoleCopyWith<$Res> {
  factory _$$RoleDataImplCopyWith(
          _$RoleDataImpl value, $Res Function(_$RoleDataImpl) then) =
      __$$RoleDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String slug});
}

/// @nodoc
class __$$RoleDataImplCopyWithImpl<$Res>
    extends _$RoleCopyWithImpl<$Res, _$RoleDataImpl>
    implements _$$RoleDataImplCopyWith<$Res> {
  __$$RoleDataImplCopyWithImpl(
      _$RoleDataImpl _value, $Res Function(_$RoleDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? slug = null,
  }) {
    return _then(_$RoleDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      slug: null == slug
          ? _value.slug
          : slug // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoleDataImpl implements RoleData {
  const _$RoleDataImpl(
      {required this.id, required this.name, required this.slug});

  factory _$RoleDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoleDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String slug;

  @override
  String toString() {
    return 'Role(id: $id, name: $name, slug: $slug)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoleDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.slug, slug) || other.slug == slug));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, slug);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RoleDataImplCopyWith<_$RoleDataImpl> get copyWith =>
      __$$RoleDataImplCopyWithImpl<_$RoleDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoleDataImplToJson(
      this,
    );
  }
}

abstract class RoleData implements Role {
  const factory RoleData(
      {required final String id,
      required final String name,
      required final String slug}) = _$RoleDataImpl;

  factory RoleData.fromJson(Map<String, dynamic> json) =
      _$RoleDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get slug;
  @override
  @JsonKey(ignore: true)
  _$$RoleDataImplCopyWith<_$RoleDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeResponse _$MeResponseFromJson(Map<String, dynamic> json) {
  return MeResponseData.fromJson(json);
}

/// @nodoc
mixin _$MeResponse {
  User get user => throw _privateConstructorUsedError;
  Organization? get organization => throw _privateConstructorUsedError;
  Role? get role => throw _privateConstructorUsedError;
  List<String> get permissions => throw _privateConstructorUsedError;
  Map<String, List<String>> get allowedActions =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MeResponseCopyWith<MeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeResponseCopyWith<$Res> {
  factory $MeResponseCopyWith(
          MeResponse value, $Res Function(MeResponse) then) =
      _$MeResponseCopyWithImpl<$Res, MeResponse>;
  @useResult
  $Res call(
      {User user,
      Organization? organization,
      Role? role,
      List<String> permissions,
      Map<String, List<String>> allowedActions});

  $UserCopyWith<$Res> get user;
  $OrganizationCopyWith<$Res>? get organization;
  $RoleCopyWith<$Res>? get role;
}

/// @nodoc
class _$MeResponseCopyWithImpl<$Res, $Val extends MeResponse>
    implements $MeResponseCopyWith<$Res> {
  _$MeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? organization = freezed,
    Object? role = freezed,
    Object? permissions = null,
    Object? allowedActions = null,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      organization: freezed == organization
          ? _value.organization
          : organization // ignore: cast_nullable_to_non_nullable
              as Organization?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as Role?,
      permissions: null == permissions
          ? _value.permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      allowedActions: null == allowedActions
          ? _value.allowedActions
          : allowedActions // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $OrganizationCopyWith<$Res>? get organization {
    if (_value.organization == null) {
      return null;
    }

    return $OrganizationCopyWith<$Res>(_value.organization!, (value) {
      return _then(_value.copyWith(organization: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $RoleCopyWith<$Res>? get role {
    if (_value.role == null) {
      return null;
    }

    return $RoleCopyWith<$Res>(_value.role!, (value) {
      return _then(_value.copyWith(role: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MeResponseDataImplCopyWith<$Res>
    implements $MeResponseCopyWith<$Res> {
  factory _$$MeResponseDataImplCopyWith(_$MeResponseDataImpl value,
          $Res Function(_$MeResponseDataImpl) then) =
      __$$MeResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {User user,
      Organization? organization,
      Role? role,
      List<String> permissions,
      Map<String, List<String>> allowedActions});

  @override
  $UserCopyWith<$Res> get user;
  @override
  $OrganizationCopyWith<$Res>? get organization;
  @override
  $RoleCopyWith<$Res>? get role;
}

/// @nodoc
class __$$MeResponseDataImplCopyWithImpl<$Res>
    extends _$MeResponseCopyWithImpl<$Res, _$MeResponseDataImpl>
    implements _$$MeResponseDataImplCopyWith<$Res> {
  __$$MeResponseDataImplCopyWithImpl(
      _$MeResponseDataImpl _value, $Res Function(_$MeResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? organization = freezed,
    Object? role = freezed,
    Object? permissions = null,
    Object? allowedActions = null,
  }) {
    return _then(_$MeResponseDataImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      organization: freezed == organization
          ? _value.organization
          : organization // ignore: cast_nullable_to_non_nullable
              as Organization?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as Role?,
      permissions: null == permissions
          ? _value._permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      allowedActions: null == allowedActions
          ? _value._allowedActions
          : allowedActions // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeResponseDataImpl implements MeResponseData {
  const _$MeResponseDataImpl(
      {required this.user,
      this.organization,
      this.role,
      required final List<String> permissions,
      final Map<String, List<String>> allowedActions =
          const <String, List<String>>{}})
      : _permissions = permissions,
        _allowedActions = allowedActions;

  factory _$MeResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeResponseDataImplFromJson(json);

  @override
  final User user;
  @override
  final Organization? organization;
  @override
  final Role? role;
  final List<String> _permissions;
  @override
  List<String> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

  final Map<String, List<String>> _allowedActions;
  @override
  @JsonKey()
  Map<String, List<String>> get allowedActions {
    if (_allowedActions is EqualUnmodifiableMapView) return _allowedActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_allowedActions);
  }

  @override
  String toString() {
    return 'MeResponse(user: $user, organization: $organization, role: $role, permissions: $permissions, allowedActions: $allowedActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeResponseDataImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.organization, organization) ||
                other.organization == organization) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality()
                .equals(other._permissions, _permissions) &&
            const DeepCollectionEquality()
                .equals(other._allowedActions, _allowedActions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      user,
      organization,
      role,
      const DeepCollectionEquality().hash(_permissions),
      const DeepCollectionEquality().hash(_allowedActions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MeResponseDataImplCopyWith<_$MeResponseDataImpl> get copyWith =>
      __$$MeResponseDataImplCopyWithImpl<_$MeResponseDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeResponseDataImplToJson(
      this,
    );
  }
}

abstract class MeResponseData implements MeResponse {
  const factory MeResponseData(
      {required final User user,
      final Organization? organization,
      final Role? role,
      required final List<String> permissions,
      final Map<String, List<String>> allowedActions}) = _$MeResponseDataImpl;

  factory MeResponseData.fromJson(Map<String, dynamic> json) =
      _$MeResponseDataImpl.fromJson;

  @override
  User get user;
  @override
  Organization? get organization;
  @override
  Role? get role;
  @override
  List<String> get permissions;
  @override
  Map<String, List<String>> get allowedActions;
  @override
  @JsonKey(ignore: true)
  _$$MeResponseDataImplCopyWith<_$MeResponseDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardResponse _$DashboardResponseFromJson(Map<String, dynamic> json) {
  return DashboardResponseData.fromJson(json);
}

/// @nodoc
mixin _$DashboardResponse {
  int get totalWasteRecords => throw _privateConstructorUsedError;
  int get pendingApprovals => throw _privateConstructorUsedError;
  int get draftRecords => throw _privateConstructorUsedError;
  int get submittedRecords => throw _privateConstructorUsedError;
  int get approvedRecords => throw _privateConstructorUsedError;
  int get rejectedRecords => throw _privateConstructorUsedError;
  int get totalTransportations => throw _privateConstructorUsedError;
  int get pendingTransportations => throw _privateConstructorUsedError;
  int get dispatchedTransportations => throw _privateConstructorUsedError;
  int get deliveredTransportations => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DashboardResponseCopyWith<DashboardResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardResponseCopyWith<$Res> {
  factory $DashboardResponseCopyWith(
          DashboardResponse value, $Res Function(DashboardResponse) then) =
      _$DashboardResponseCopyWithImpl<$Res, DashboardResponse>;
  @useResult
  $Res call(
      {int totalWasteRecords,
      int pendingApprovals,
      int draftRecords,
      int submittedRecords,
      int approvedRecords,
      int rejectedRecords,
      int totalTransportations,
      int pendingTransportations,
      int dispatchedTransportations,
      int deliveredTransportations});
}

/// @nodoc
class _$DashboardResponseCopyWithImpl<$Res, $Val extends DashboardResponse>
    implements $DashboardResponseCopyWith<$Res> {
  _$DashboardResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalWasteRecords = null,
    Object? pendingApprovals = null,
    Object? draftRecords = null,
    Object? submittedRecords = null,
    Object? approvedRecords = null,
    Object? rejectedRecords = null,
    Object? totalTransportations = null,
    Object? pendingTransportations = null,
    Object? dispatchedTransportations = null,
    Object? deliveredTransportations = null,
  }) {
    return _then(_value.copyWith(
      totalWasteRecords: null == totalWasteRecords
          ? _value.totalWasteRecords
          : totalWasteRecords // ignore: cast_nullable_to_non_nullable
              as int,
      pendingApprovals: null == pendingApprovals
          ? _value.pendingApprovals
          : pendingApprovals // ignore: cast_nullable_to_non_nullable
              as int,
      draftRecords: null == draftRecords
          ? _value.draftRecords
          : draftRecords // ignore: cast_nullable_to_non_nullable
              as int,
      submittedRecords: null == submittedRecords
          ? _value.submittedRecords
          : submittedRecords // ignore: cast_nullable_to_non_nullable
              as int,
      approvedRecords: null == approvedRecords
          ? _value.approvedRecords
          : approvedRecords // ignore: cast_nullable_to_non_nullable
              as int,
      rejectedRecords: null == rejectedRecords
          ? _value.rejectedRecords
          : rejectedRecords // ignore: cast_nullable_to_non_nullable
              as int,
      totalTransportations: null == totalTransportations
          ? _value.totalTransportations
          : totalTransportations // ignore: cast_nullable_to_non_nullable
              as int,
      pendingTransportations: null == pendingTransportations
          ? _value.pendingTransportations
          : pendingTransportations // ignore: cast_nullable_to_non_nullable
              as int,
      dispatchedTransportations: null == dispatchedTransportations
          ? _value.dispatchedTransportations
          : dispatchedTransportations // ignore: cast_nullable_to_non_nullable
              as int,
      deliveredTransportations: null == deliveredTransportations
          ? _value.deliveredTransportations
          : deliveredTransportations // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardResponseDataImplCopyWith<$Res>
    implements $DashboardResponseCopyWith<$Res> {
  factory _$$DashboardResponseDataImplCopyWith(
          _$DashboardResponseDataImpl value,
          $Res Function(_$DashboardResponseDataImpl) then) =
      __$$DashboardResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalWasteRecords,
      int pendingApprovals,
      int draftRecords,
      int submittedRecords,
      int approvedRecords,
      int rejectedRecords,
      int totalTransportations,
      int pendingTransportations,
      int dispatchedTransportations,
      int deliveredTransportations});
}

/// @nodoc
class __$$DashboardResponseDataImplCopyWithImpl<$Res>
    extends _$DashboardResponseCopyWithImpl<$Res, _$DashboardResponseDataImpl>
    implements _$$DashboardResponseDataImplCopyWith<$Res> {
  __$$DashboardResponseDataImplCopyWithImpl(_$DashboardResponseDataImpl _value,
      $Res Function(_$DashboardResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalWasteRecords = null,
    Object? pendingApprovals = null,
    Object? draftRecords = null,
    Object? submittedRecords = null,
    Object? approvedRecords = null,
    Object? rejectedRecords = null,
    Object? totalTransportations = null,
    Object? pendingTransportations = null,
    Object? dispatchedTransportations = null,
    Object? deliveredTransportations = null,
  }) {
    return _then(_$DashboardResponseDataImpl(
      totalWasteRecords: null == totalWasteRecords
          ? _value.totalWasteRecords
          : totalWasteRecords // ignore: cast_nullable_to_non_nullable
              as int,
      pendingApprovals: null == pendingApprovals
          ? _value.pendingApprovals
          : pendingApprovals // ignore: cast_nullable_to_non_nullable
              as int,
      draftRecords: null == draftRecords
          ? _value.draftRecords
          : draftRecords // ignore: cast_nullable_to_non_nullable
              as int,
      submittedRecords: null == submittedRecords
          ? _value.submittedRecords
          : submittedRecords // ignore: cast_nullable_to_non_nullable
              as int,
      approvedRecords: null == approvedRecords
          ? _value.approvedRecords
          : approvedRecords // ignore: cast_nullable_to_non_nullable
              as int,
      rejectedRecords: null == rejectedRecords
          ? _value.rejectedRecords
          : rejectedRecords // ignore: cast_nullable_to_non_nullable
              as int,
      totalTransportations: null == totalTransportations
          ? _value.totalTransportations
          : totalTransportations // ignore: cast_nullable_to_non_nullable
              as int,
      pendingTransportations: null == pendingTransportations
          ? _value.pendingTransportations
          : pendingTransportations // ignore: cast_nullable_to_non_nullable
              as int,
      dispatchedTransportations: null == dispatchedTransportations
          ? _value.dispatchedTransportations
          : dispatchedTransportations // ignore: cast_nullable_to_non_nullable
              as int,
      deliveredTransportations: null == deliveredTransportations
          ? _value.deliveredTransportations
          : deliveredTransportations // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardResponseDataImpl implements DashboardResponseData {
  const _$DashboardResponseDataImpl(
      {required this.totalWasteRecords,
      required this.pendingApprovals,
      required this.draftRecords,
      required this.submittedRecords,
      required this.approvedRecords,
      required this.rejectedRecords,
      required this.totalTransportations,
      required this.pendingTransportations,
      required this.dispatchedTransportations,
      required this.deliveredTransportations});

  factory _$DashboardResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardResponseDataImplFromJson(json);

  @override
  final int totalWasteRecords;
  @override
  final int pendingApprovals;
  @override
  final int draftRecords;
  @override
  final int submittedRecords;
  @override
  final int approvedRecords;
  @override
  final int rejectedRecords;
  @override
  final int totalTransportations;
  @override
  final int pendingTransportations;
  @override
  final int dispatchedTransportations;
  @override
  final int deliveredTransportations;

  @override
  String toString() {
    return 'DashboardResponse(totalWasteRecords: $totalWasteRecords, pendingApprovals: $pendingApprovals, draftRecords: $draftRecords, submittedRecords: $submittedRecords, approvedRecords: $approvedRecords, rejectedRecords: $rejectedRecords, totalTransportations: $totalTransportations, pendingTransportations: $pendingTransportations, dispatchedTransportations: $dispatchedTransportations, deliveredTransportations: $deliveredTransportations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardResponseDataImpl &&
            (identical(other.totalWasteRecords, totalWasteRecords) ||
                other.totalWasteRecords == totalWasteRecords) &&
            (identical(other.pendingApprovals, pendingApprovals) ||
                other.pendingApprovals == pendingApprovals) &&
            (identical(other.draftRecords, draftRecords) ||
                other.draftRecords == draftRecords) &&
            (identical(other.submittedRecords, submittedRecords) ||
                other.submittedRecords == submittedRecords) &&
            (identical(other.approvedRecords, approvedRecords) ||
                other.approvedRecords == approvedRecords) &&
            (identical(other.rejectedRecords, rejectedRecords) ||
                other.rejectedRecords == rejectedRecords) &&
            (identical(other.totalTransportations, totalTransportations) ||
                other.totalTransportations == totalTransportations) &&
            (identical(other.pendingTransportations, pendingTransportations) ||
                other.pendingTransportations == pendingTransportations) &&
            (identical(other.dispatchedTransportations,
                    dispatchedTransportations) ||
                other.dispatchedTransportations == dispatchedTransportations) &&
            (identical(
                    other.deliveredTransportations, deliveredTransportations) ||
                other.deliveredTransportations == deliveredTransportations));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalWasteRecords,
      pendingApprovals,
      draftRecords,
      submittedRecords,
      approvedRecords,
      rejectedRecords,
      totalTransportations,
      pendingTransportations,
      dispatchedTransportations,
      deliveredTransportations);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardResponseDataImplCopyWith<_$DashboardResponseDataImpl>
      get copyWith => __$$DashboardResponseDataImplCopyWithImpl<
          _$DashboardResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardResponseDataImplToJson(
      this,
    );
  }
}

abstract class DashboardResponseData implements DashboardResponse {
  const factory DashboardResponseData(
          {required final int totalWasteRecords,
          required final int pendingApprovals,
          required final int draftRecords,
          required final int submittedRecords,
          required final int approvedRecords,
          required final int rejectedRecords,
          required final int totalTransportations,
          required final int pendingTransportations,
          required final int dispatchedTransportations,
          required final int deliveredTransportations}) =
      _$DashboardResponseDataImpl;

  factory DashboardResponseData.fromJson(Map<String, dynamic> json) =
      _$DashboardResponseDataImpl.fromJson;

  @override
  int get totalWasteRecords;
  @override
  int get pendingApprovals;
  @override
  int get draftRecords;
  @override
  int get submittedRecords;
  @override
  int get approvedRecords;
  @override
  int get rejectedRecords;
  @override
  int get totalTransportations;
  @override
  int get pendingTransportations;
  @override
  int get dispatchedTransportations;
  @override
  int get deliveredTransportations;
  @override
  @JsonKey(ignore: true)
  _$$DashboardResponseDataImplCopyWith<_$DashboardResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

LookupsResponse _$LookupsResponseFromJson(Map<String, dynamic> json) {
  return LookupsResponseData.fromJson(json);
}

/// @nodoc
mixin _$LookupsResponse {
  List<WasteType> get wasteTypes => throw _privateConstructorUsedError;
  List<Vendor> get vendors => throw _privateConstructorUsedError;
  List<LookupOption> get statusOptions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LookupsResponseCopyWith<LookupsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LookupsResponseCopyWith<$Res> {
  factory $LookupsResponseCopyWith(
          LookupsResponse value, $Res Function(LookupsResponse) then) =
      _$LookupsResponseCopyWithImpl<$Res, LookupsResponse>;
  @useResult
  $Res call(
      {List<WasteType> wasteTypes,
      List<Vendor> vendors,
      List<LookupOption> statusOptions});
}

/// @nodoc
class _$LookupsResponseCopyWithImpl<$Res, $Val extends LookupsResponse>
    implements $LookupsResponseCopyWith<$Res> {
  _$LookupsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wasteTypes = null,
    Object? vendors = null,
    Object? statusOptions = null,
  }) {
    return _then(_value.copyWith(
      wasteTypes: null == wasteTypes
          ? _value.wasteTypes
          : wasteTypes // ignore: cast_nullable_to_non_nullable
              as List<WasteType>,
      vendors: null == vendors
          ? _value.vendors
          : vendors // ignore: cast_nullable_to_non_nullable
              as List<Vendor>,
      statusOptions: null == statusOptions
          ? _value.statusOptions
          : statusOptions // ignore: cast_nullable_to_non_nullable
              as List<LookupOption>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LookupsResponseDataImplCopyWith<$Res>
    implements $LookupsResponseCopyWith<$Res> {
  factory _$$LookupsResponseDataImplCopyWith(_$LookupsResponseDataImpl value,
          $Res Function(_$LookupsResponseDataImpl) then) =
      __$$LookupsResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<WasteType> wasteTypes,
      List<Vendor> vendors,
      List<LookupOption> statusOptions});
}

/// @nodoc
class __$$LookupsResponseDataImplCopyWithImpl<$Res>
    extends _$LookupsResponseCopyWithImpl<$Res, _$LookupsResponseDataImpl>
    implements _$$LookupsResponseDataImplCopyWith<$Res> {
  __$$LookupsResponseDataImplCopyWithImpl(_$LookupsResponseDataImpl _value,
      $Res Function(_$LookupsResponseDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wasteTypes = null,
    Object? vendors = null,
    Object? statusOptions = null,
  }) {
    return _then(_$LookupsResponseDataImpl(
      wasteTypes: null == wasteTypes
          ? _value._wasteTypes
          : wasteTypes // ignore: cast_nullable_to_non_nullable
              as List<WasteType>,
      vendors: null == vendors
          ? _value._vendors
          : vendors // ignore: cast_nullable_to_non_nullable
              as List<Vendor>,
      statusOptions: null == statusOptions
          ? _value._statusOptions
          : statusOptions // ignore: cast_nullable_to_non_nullable
              as List<LookupOption>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LookupsResponseDataImpl implements LookupsResponseData {
  const _$LookupsResponseDataImpl(
      {required final List<WasteType> wasteTypes,
      required final List<Vendor> vendors,
      required final List<LookupOption> statusOptions})
      : _wasteTypes = wasteTypes,
        _vendors = vendors,
        _statusOptions = statusOptions;

  factory _$LookupsResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LookupsResponseDataImplFromJson(json);

  final List<WasteType> _wasteTypes;
  @override
  List<WasteType> get wasteTypes {
    if (_wasteTypes is EqualUnmodifiableListView) return _wasteTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_wasteTypes);
  }

  final List<Vendor> _vendors;
  @override
  List<Vendor> get vendors {
    if (_vendors is EqualUnmodifiableListView) return _vendors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vendors);
  }

  final List<LookupOption> _statusOptions;
  @override
  List<LookupOption> get statusOptions {
    if (_statusOptions is EqualUnmodifiableListView) return _statusOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_statusOptions);
  }

  @override
  String toString() {
    return 'LookupsResponse(wasteTypes: $wasteTypes, vendors: $vendors, statusOptions: $statusOptions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LookupsResponseDataImpl &&
            const DeepCollectionEquality()
                .equals(other._wasteTypes, _wasteTypes) &&
            const DeepCollectionEquality().equals(other._vendors, _vendors) &&
            const DeepCollectionEquality()
                .equals(other._statusOptions, _statusOptions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_wasteTypes),
      const DeepCollectionEquality().hash(_vendors),
      const DeepCollectionEquality().hash(_statusOptions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LookupsResponseDataImplCopyWith<_$LookupsResponseDataImpl> get copyWith =>
      __$$LookupsResponseDataImplCopyWithImpl<_$LookupsResponseDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LookupsResponseDataImplToJson(
      this,
    );
  }
}

abstract class LookupsResponseData implements LookupsResponse {
  const factory LookupsResponseData(
          {required final List<WasteType> wasteTypes,
          required final List<Vendor> vendors,
          required final List<LookupOption> statusOptions}) =
      _$LookupsResponseDataImpl;

  factory LookupsResponseData.fromJson(Map<String, dynamic> json) =
      _$LookupsResponseDataImpl.fromJson;

  @override
  List<WasteType> get wasteTypes;
  @override
  List<Vendor> get vendors;
  @override
  List<LookupOption> get statusOptions;
  @override
  @JsonKey(ignore: true)
  _$$LookupsResponseDataImplCopyWith<_$LookupsResponseDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LookupOption _$LookupOptionFromJson(Map<String, dynamic> json) {
  return LookupOptionData.fromJson(json);
}

/// @nodoc
mixin _$LookupOption {
  String get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LookupOptionCopyWith<LookupOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LookupOptionCopyWith<$Res> {
  factory $LookupOptionCopyWith(
          LookupOption value, $Res Function(LookupOption) then) =
      _$LookupOptionCopyWithImpl<$Res, LookupOption>;
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class _$LookupOptionCopyWithImpl<$Res, $Val extends LookupOption>
    implements $LookupOptionCopyWith<$Res> {
  _$LookupOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LookupOptionDataImplCopyWith<$Res>
    implements $LookupOptionCopyWith<$Res> {
  factory _$$LookupOptionDataImplCopyWith(_$LookupOptionDataImpl value,
          $Res Function(_$LookupOptionDataImpl) then) =
      __$$LookupOptionDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, String label});
}

/// @nodoc
class __$$LookupOptionDataImplCopyWithImpl<$Res>
    extends _$LookupOptionCopyWithImpl<$Res, _$LookupOptionDataImpl>
    implements _$$LookupOptionDataImplCopyWith<$Res> {
  __$$LookupOptionDataImplCopyWithImpl(_$LookupOptionDataImpl _value,
      $Res Function(_$LookupOptionDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$LookupOptionDataImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LookupOptionDataImpl implements LookupOptionData {
  const _$LookupOptionDataImpl({required this.value, required this.label});

  factory _$LookupOptionDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LookupOptionDataImplFromJson(json);

  @override
  final String value;
  @override
  final String label;

  @override
  String toString() {
    return 'LookupOption(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LookupOptionDataImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LookupOptionDataImplCopyWith<_$LookupOptionDataImpl> get copyWith =>
      __$$LookupOptionDataImplCopyWithImpl<_$LookupOptionDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LookupOptionDataImplToJson(
      this,
    );
  }
}

abstract class LookupOptionData implements LookupOption {
  const factory LookupOptionData(
      {required final String value,
      required final String label}) = _$LookupOptionDataImpl;

  factory LookupOptionData.fromJson(Map<String, dynamic> json) =
      _$LookupOptionDataImpl.fromJson;

  @override
  String get value;
  @override
  String get label;
  @override
  @JsonKey(ignore: true)
  _$$LookupOptionDataImplCopyWith<_$LookupOptionDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WasteType _$WasteTypeFromJson(Map<String, dynamic> json) {
  return WasteTypeData.fromJson(json);
}

/// @nodoc
mixin _$WasteType {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WasteTypeCopyWith<WasteType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WasteTypeCopyWith<$Res> {
  factory $WasteTypeCopyWith(WasteType value, $Res Function(WasteType) then) =
      _$WasteTypeCopyWithImpl<$Res, WasteType>;
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String? description,
      bool isActive});
}

/// @nodoc
class _$WasteTypeCopyWithImpl<$Res, $Val extends WasteType>
    implements $WasteTypeCopyWith<$Res> {
  _$WasteTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? description = freezed,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WasteTypeDataImplCopyWith<$Res>
    implements $WasteTypeCopyWith<$Res> {
  factory _$$WasteTypeDataImplCopyWith(
          _$WasteTypeDataImpl value, $Res Function(_$WasteTypeDataImpl) then) =
      __$$WasteTypeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String? description,
      bool isActive});
}

/// @nodoc
class __$$WasteTypeDataImplCopyWithImpl<$Res>
    extends _$WasteTypeCopyWithImpl<$Res, _$WasteTypeDataImpl>
    implements _$$WasteTypeDataImplCopyWith<$Res> {
  __$$WasteTypeDataImplCopyWithImpl(
      _$WasteTypeDataImpl _value, $Res Function(_$WasteTypeDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? description = freezed,
    Object? isActive = null,
  }) {
    return _then(_$WasteTypeDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WasteTypeDataImpl implements WasteTypeData {
  const _$WasteTypeDataImpl(
      {required this.id,
      required this.name,
      required this.code,
      this.description,
      this.isActive = true});

  factory _$WasteTypeDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WasteTypeDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String? description;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'WasteType(id: $id, name: $name, code: $code, description: $description, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WasteTypeDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, code, description, isActive);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WasteTypeDataImplCopyWith<_$WasteTypeDataImpl> get copyWith =>
      __$$WasteTypeDataImplCopyWithImpl<_$WasteTypeDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WasteTypeDataImplToJson(
      this,
    );
  }
}

abstract class WasteTypeData implements WasteType {
  const factory WasteTypeData(
      {required final String id,
      required final String name,
      required final String code,
      final String? description,
      final bool isActive}) = _$WasteTypeDataImpl;

  factory WasteTypeData.fromJson(Map<String, dynamic> json) =
      _$WasteTypeDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String? get description;
  @override
  bool get isActive;
  @override
  @JsonKey(ignore: true)
  _$$WasteTypeDataImplCopyWith<_$WasteTypeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Vendor _$VendorFromJson(Map<String, dynamic> json) {
  return VendorData.fromJson(json);
}

/// @nodoc
mixin _$Vendor {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VendorCopyWith<Vendor> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VendorCopyWith<$Res> {
  factory $VendorCopyWith(Vendor value, $Res Function(Vendor) then) =
      _$VendorCopyWithImpl<$Res, Vendor>;
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String? address,
      String? phone,
      String? email,
      bool isActive});
}

/// @nodoc
class _$VendorCopyWithImpl<$Res, $Val extends Vendor>
    implements $VendorCopyWith<$Res> {
  _$VendorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? address = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VendorDataImplCopyWith<$Res>
    implements $VendorCopyWith<$Res> {
  factory _$$VendorDataImplCopyWith(
          _$VendorDataImpl value, $Res Function(_$VendorDataImpl) then) =
      __$$VendorDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String? address,
      String? phone,
      String? email,
      bool isActive});
}

/// @nodoc
class __$$VendorDataImplCopyWithImpl<$Res>
    extends _$VendorCopyWithImpl<$Res, _$VendorDataImpl>
    implements _$$VendorDataImplCopyWith<$Res> {
  __$$VendorDataImplCopyWithImpl(
      _$VendorDataImpl _value, $Res Function(_$VendorDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? address = freezed,
    Object? phone = freezed,
    Object? email = freezed,
    Object? isActive = null,
  }) {
    return _then(_$VendorDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VendorDataImpl implements VendorData {
  const _$VendorDataImpl(
      {required this.id,
      required this.name,
      required this.code,
      this.address,
      this.phone,
      this.email,
      this.isActive = true});

  factory _$VendorDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$VendorDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String? address;
  @override
  final String? phone;
  @override
  final String? email;
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'Vendor(id: $id, name: $name, code: $code, address: $address, phone: $phone, email: $email, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VendorDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, code, address, phone, email, isActive);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VendorDataImplCopyWith<_$VendorDataImpl> get copyWith =>
      __$$VendorDataImplCopyWithImpl<_$VendorDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VendorDataImplToJson(
      this,
    );
  }
}

abstract class VendorData implements Vendor {
  const factory VendorData(
      {required final String id,
      required final String name,
      required final String code,
      final String? address,
      final String? phone,
      final String? email,
      final bool isActive}) = _$VendorDataImpl;

  factory VendorData.fromJson(Map<String, dynamic> json) =
      _$VendorDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String? get address;
  @override
  String? get phone;
  @override
  String? get email;
  @override
  bool get isActive;
  @override
  @JsonKey(ignore: true)
  _$$VendorDataImplCopyWith<_$VendorDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
