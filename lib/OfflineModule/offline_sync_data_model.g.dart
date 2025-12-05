// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_sync_data_model.dart';

// ignore_for_file: type=lint
class $OfflineQuickOrderCustomersTable extends OfflineQuickOrderCustomers
    with
        TableInfo<$OfflineQuickOrderCustomersTable, OfflineQuickOrderCustomer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineQuickOrderCustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: () => const Uuid().v4());
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('customer'));
  static const VerificationMeta _countryMeta =
      const VerificationMeta('country');
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
      'country', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _phoneNumberMeta =
      const VerificationMeta('phoneNumber');
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
      'phone_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _alternatePhoneNumberMeta =
      const VerificationMeta('alternatePhoneNumber');
  @override
  late final GeneratedColumn<String> alternatePhoneNumber =
      GeneratedColumn<String>('alternate_phone_number', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customerNameMeta =
      const VerificationMeta('customerName');
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
      'customer_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
      'gender', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateOfBirthMeta =
      const VerificationMeta('dateOfBirth');
  @override
  late final GeneratedColumn<String> dateOfBirth = GeneratedColumn<String>(
      'date_of_birth', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customerFrontMeta =
      const VerificationMeta('customerFront');
  @override
  late final GeneratedColumn<String> customerFront = GeneratedColumn<String>(
      'customer_front', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customerBackMeta =
      const VerificationMeta('customerBack');
  @override
  late final GeneratedColumn<String> customerBack = GeneratedColumn<String>(
      'customer_back', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customerSideMeta =
      const VerificationMeta('customerSide');
  @override
  late final GeneratedColumn<String> customerSide = GeneratedColumn<String>(
      'customer_side', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isSyncedMeta =
      const VerificationMeta('isSynced');
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
      'is_synced', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_synced" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dataType,
        country,
        phoneNumber,
        email,
        alternatePhoneNumber,
        customerName,
        gender,
        dateOfBirth,
        address,
        customerFront,
        customerBack,
        customerSide,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_quick_order_customers';
  @override
  VerificationContext validateIntegrity(
      Insertable<OfflineQuickOrderCustomer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('country')) {
      context.handle(_countryMeta,
          country.isAcceptableOrUnknown(data['country']!, _countryMeta));
    }
    if (data.containsKey('phone_number')) {
      context.handle(
          _phoneNumberMeta,
          phoneNumber.isAcceptableOrUnknown(
              data['phone_number']!, _phoneNumberMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('alternate_phone_number')) {
      context.handle(
          _alternatePhoneNumberMeta,
          alternatePhoneNumber.isAcceptableOrUnknown(
              data['alternate_phone_number']!, _alternatePhoneNumberMeta));
    }
    if (data.containsKey('customer_name')) {
      context.handle(
          _customerNameMeta,
          customerName.isAcceptableOrUnknown(
              data['customer_name']!, _customerNameMeta));
    }
    if (data.containsKey('gender')) {
      context.handle(_genderMeta,
          gender.isAcceptableOrUnknown(data['gender']!, _genderMeta));
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
          _dateOfBirthMeta,
          dateOfBirth.isAcceptableOrUnknown(
              data['date_of_birth']!, _dateOfBirthMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('customer_front')) {
      context.handle(
          _customerFrontMeta,
          customerFront.isAcceptableOrUnknown(
              data['customer_front']!, _customerFrontMeta));
    }
    if (data.containsKey('customer_back')) {
      context.handle(
          _customerBackMeta,
          customerBack.isAcceptableOrUnknown(
              data['customer_back']!, _customerBackMeta));
    }
    if (data.containsKey('customer_side')) {
      context.handle(
          _customerSideMeta,
          customerSide.isAcceptableOrUnknown(
              data['customer_side']!, _customerSideMeta));
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OfflineQuickOrderCustomer map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineQuickOrderCustomer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      country: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country']),
      phoneNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone_number']),
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      alternatePhoneNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}alternate_phone_number']),
      customerName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_name']),
      gender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gender']),
      dateOfBirth: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_of_birth']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      customerFront: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_front']),
      customerBack: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_back']),
      customerSide: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_side']),
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $OfflineQuickOrderCustomersTable createAlias(String alias) {
    return $OfflineQuickOrderCustomersTable(attachedDatabase, alias);
  }
}

class OfflineQuickOrderCustomer extends DataClass
    implements Insertable<OfflineQuickOrderCustomer> {
  final String id;
  final String dataType;
  final String? country;
  final String? phoneNumber;
  final String? email;
  final String? alternatePhoneNumber;
  final String? customerName;
  final String? gender;
  final String? dateOfBirth;
  final String? address;
  final String? customerFront;
  final String? customerBack;
  final String? customerSide;
  final bool isSynced;
  const OfflineQuickOrderCustomer(
      {required this.id,
      required this.dataType,
      this.country,
      this.phoneNumber,
      this.email,
      this.alternatePhoneNumber,
      this.customerName,
      this.gender,
      this.dateOfBirth,
      this.address,
      this.customerFront,
      this.customerBack,
      this.customerSide,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['data_type'] = Variable<String>(dataType);
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || alternatePhoneNumber != null) {
      map['alternate_phone_number'] = Variable<String>(alternatePhoneNumber);
    }
    if (!nullToAbsent || customerName != null) {
      map['customer_name'] = Variable<String>(customerName);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<String>(dateOfBirth);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || customerFront != null) {
      map['customer_front'] = Variable<String>(customerFront);
    }
    if (!nullToAbsent || customerBack != null) {
      map['customer_back'] = Variable<String>(customerBack);
    }
    if (!nullToAbsent || customerSide != null) {
      map['customer_side'] = Variable<String>(customerSide);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  OfflineQuickOrderCustomersCompanion toCompanion(bool nullToAbsent) {
    return OfflineQuickOrderCustomersCompanion(
      id: Value(id),
      dataType: Value(dataType),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      alternatePhoneNumber: alternatePhoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(alternatePhoneNumber),
      customerName: customerName == null && nullToAbsent
          ? const Value.absent()
          : Value(customerName),
      gender:
          gender == null && nullToAbsent ? const Value.absent() : Value(gender),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      customerFront: customerFront == null && nullToAbsent
          ? const Value.absent()
          : Value(customerFront),
      customerBack: customerBack == null && nullToAbsent
          ? const Value.absent()
          : Value(customerBack),
      customerSide: customerSide == null && nullToAbsent
          ? const Value.absent()
          : Value(customerSide),
      isSynced: Value(isSynced),
    );
  }

  factory OfflineQuickOrderCustomer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineQuickOrderCustomer(
      id: serializer.fromJson<String>(json['id']),
      dataType: serializer.fromJson<String>(json['dataType']),
      country: serializer.fromJson<String?>(json['country']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      alternatePhoneNumber:
          serializer.fromJson<String?>(json['alternatePhoneNumber']),
      customerName: serializer.fromJson<String?>(json['customerName']),
      gender: serializer.fromJson<String?>(json['gender']),
      dateOfBirth: serializer.fromJson<String?>(json['dateOfBirth']),
      address: serializer.fromJson<String?>(json['address']),
      customerFront: serializer.fromJson<String?>(json['customerFront']),
      customerBack: serializer.fromJson<String?>(json['customerBack']),
      customerSide: serializer.fromJson<String?>(json['customerSide']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dataType': serializer.toJson<String>(dataType),
      'country': serializer.toJson<String?>(country),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'alternatePhoneNumber': serializer.toJson<String?>(alternatePhoneNumber),
      'customerName': serializer.toJson<String?>(customerName),
      'gender': serializer.toJson<String?>(gender),
      'dateOfBirth': serializer.toJson<String?>(dateOfBirth),
      'address': serializer.toJson<String?>(address),
      'customerFront': serializer.toJson<String?>(customerFront),
      'customerBack': serializer.toJson<String?>(customerBack),
      'customerSide': serializer.toJson<String?>(customerSide),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  OfflineQuickOrderCustomer copyWith(
          {String? id,
          String? dataType,
          Value<String?> country = const Value.absent(),
          Value<String?> phoneNumber = const Value.absent(),
          Value<String?> email = const Value.absent(),
          Value<String?> alternatePhoneNumber = const Value.absent(),
          Value<String?> customerName = const Value.absent(),
          Value<String?> gender = const Value.absent(),
          Value<String?> dateOfBirth = const Value.absent(),
          Value<String?> address = const Value.absent(),
          Value<String?> customerFront = const Value.absent(),
          Value<String?> customerBack = const Value.absent(),
          Value<String?> customerSide = const Value.absent(),
          bool? isSynced}) =>
      OfflineQuickOrderCustomer(
        id: id ?? this.id,
        dataType: dataType ?? this.dataType,
        country: country.present ? country.value : this.country,
        phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
        email: email.present ? email.value : this.email,
        alternatePhoneNumber: alternatePhoneNumber.present
            ? alternatePhoneNumber.value
            : this.alternatePhoneNumber,
        customerName:
            customerName.present ? customerName.value : this.customerName,
        gender: gender.present ? gender.value : this.gender,
        dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
        address: address.present ? address.value : this.address,
        customerFront:
            customerFront.present ? customerFront.value : this.customerFront,
        customerBack:
            customerBack.present ? customerBack.value : this.customerBack,
        customerSide:
            customerSide.present ? customerSide.value : this.customerSide,
        isSynced: isSynced ?? this.isSynced,
      );
  OfflineQuickOrderCustomer copyWithCompanion(
      OfflineQuickOrderCustomersCompanion data) {
    return OfflineQuickOrderCustomer(
      id: data.id.present ? data.id.value : this.id,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      country: data.country.present ? data.country.value : this.country,
      phoneNumber:
          data.phoneNumber.present ? data.phoneNumber.value : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      alternatePhoneNumber: data.alternatePhoneNumber.present
          ? data.alternatePhoneNumber.value
          : this.alternatePhoneNumber,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      gender: data.gender.present ? data.gender.value : this.gender,
      dateOfBirth:
          data.dateOfBirth.present ? data.dateOfBirth.value : this.dateOfBirth,
      address: data.address.present ? data.address.value : this.address,
      customerFront: data.customerFront.present
          ? data.customerFront.value
          : this.customerFront,
      customerBack: data.customerBack.present
          ? data.customerBack.value
          : this.customerBack,
      customerSide: data.customerSide.present
          ? data.customerSide.value
          : this.customerSide,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineQuickOrderCustomer(')
          ..write('id: $id, ')
          ..write('dataType: $dataType, ')
          ..write('country: $country, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('alternatePhoneNumber: $alternatePhoneNumber, ')
          ..write('customerName: $customerName, ')
          ..write('gender: $gender, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('address: $address, ')
          ..write('customerFront: $customerFront, ')
          ..write('customerBack: $customerBack, ')
          ..write('customerSide: $customerSide, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dataType,
      country,
      phoneNumber,
      email,
      alternatePhoneNumber,
      customerName,
      gender,
      dateOfBirth,
      address,
      customerFront,
      customerBack,
      customerSide,
      isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineQuickOrderCustomer &&
          other.id == this.id &&
          other.dataType == this.dataType &&
          other.country == this.country &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.alternatePhoneNumber == this.alternatePhoneNumber &&
          other.customerName == this.customerName &&
          other.gender == this.gender &&
          other.dateOfBirth == this.dateOfBirth &&
          other.address == this.address &&
          other.customerFront == this.customerFront &&
          other.customerBack == this.customerBack &&
          other.customerSide == this.customerSide &&
          other.isSynced == this.isSynced);
}

class OfflineQuickOrderCustomersCompanion
    extends UpdateCompanion<OfflineQuickOrderCustomer> {
  final Value<String> id;
  final Value<String> dataType;
  final Value<String?> country;
  final Value<String?> phoneNumber;
  final Value<String?> email;
  final Value<String?> alternatePhoneNumber;
  final Value<String?> customerName;
  final Value<String?> gender;
  final Value<String?> dateOfBirth;
  final Value<String?> address;
  final Value<String?> customerFront;
  final Value<String?> customerBack;
  final Value<String?> customerSide;
  final Value<bool> isSynced;
  final Value<int> rowid;
  const OfflineQuickOrderCustomersCompanion({
    this.id = const Value.absent(),
    this.dataType = const Value.absent(),
    this.country = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.alternatePhoneNumber = const Value.absent(),
    this.customerName = const Value.absent(),
    this.gender = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.address = const Value.absent(),
    this.customerFront = const Value.absent(),
    this.customerBack = const Value.absent(),
    this.customerSide = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OfflineQuickOrderCustomersCompanion.insert({
    this.id = const Value.absent(),
    this.dataType = const Value.absent(),
    this.country = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.alternatePhoneNumber = const Value.absent(),
    this.customerName = const Value.absent(),
    this.gender = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.address = const Value.absent(),
    this.customerFront = const Value.absent(),
    this.customerBack = const Value.absent(),
    this.customerSide = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<OfflineQuickOrderCustomer> custom({
    Expression<String>? id,
    Expression<String>? dataType,
    Expression<String>? country,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? alternatePhoneNumber,
    Expression<String>? customerName,
    Expression<String>? gender,
    Expression<String>? dateOfBirth,
    Expression<String>? address,
    Expression<String>? customerFront,
    Expression<String>? customerBack,
    Expression<String>? customerSide,
    Expression<bool>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dataType != null) 'data_type': dataType,
      if (country != null) 'country': country,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (alternatePhoneNumber != null)
        'alternate_phone_number': alternatePhoneNumber,
      if (customerName != null) 'customer_name': customerName,
      if (gender != null) 'gender': gender,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (address != null) 'address': address,
      if (customerFront != null) 'customer_front': customerFront,
      if (customerBack != null) 'customer_back': customerBack,
      if (customerSide != null) 'customer_side': customerSide,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OfflineQuickOrderCustomersCompanion copyWith(
      {Value<String>? id,
      Value<String>? dataType,
      Value<String?>? country,
      Value<String?>? phoneNumber,
      Value<String?>? email,
      Value<String?>? alternatePhoneNumber,
      Value<String?>? customerName,
      Value<String?>? gender,
      Value<String?>? dateOfBirth,
      Value<String?>? address,
      Value<String?>? customerFront,
      Value<String?>? customerBack,
      Value<String?>? customerSide,
      Value<bool>? isSynced,
      Value<int>? rowid}) {
    return OfflineQuickOrderCustomersCompanion(
      id: id ?? this.id,
      dataType: dataType ?? this.dataType,
      country: country ?? this.country,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      alternatePhoneNumber: alternatePhoneNumber ?? this.alternatePhoneNumber,
      customerName: customerName ?? this.customerName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      customerFront: customerFront ?? this.customerFront,
      customerBack: customerBack ?? this.customerBack,
      customerSide: customerSide ?? this.customerSide,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (alternatePhoneNumber.present) {
      map['alternate_phone_number'] =
          Variable<String>(alternatePhoneNumber.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(dateOfBirth.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (customerFront.present) {
      map['customer_front'] = Variable<String>(customerFront.value);
    }
    if (customerBack.present) {
      map['customer_back'] = Variable<String>(customerBack.value);
    }
    if (customerSide.present) {
      map['customer_side'] = Variable<String>(customerSide.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineQuickOrderCustomersCompanion(')
          ..write('id: $id, ')
          ..write('dataType: $dataType, ')
          ..write('country: $country, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('alternatePhoneNumber: $alternatePhoneNumber, ')
          ..write('customerName: $customerName, ')
          ..write('gender: $gender, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('address: $address, ')
          ..write('customerFront: $customerFront, ')
          ..write('customerBack: $customerBack, ')
          ..write('customerSide: $customerSide, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OfflineQuickOrderProductsTable extends OfflineQuickOrderProducts
    with TableInfo<$OfflineQuickOrderProductsTable, OfflineQuickOrderProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineQuickOrderProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('product'));
  static const VerificationMeta _jsonBodyMeta =
      const VerificationMeta('jsonBody');
  @override
  late final GeneratedColumn<String> jsonBody = GeneratedColumn<String>(
      'json_body', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [localId, customerId, dataType, jsonBody];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_quick_order_products';
  @override
  VerificationContext validateIntegrity(
      Insertable<OfflineQuickOrderProduct> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('json_body')) {
      context.handle(_jsonBodyMeta,
          jsonBody.isAcceptableOrUnknown(data['json_body']!, _jsonBodyMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  OfflineQuickOrderProduct map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineQuickOrderProduct(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      jsonBody: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}json_body']),
    );
  }

  @override
  $OfflineQuickOrderProductsTable createAlias(String alias) {
    return $OfflineQuickOrderProductsTable(attachedDatabase, alias);
  }
}

class OfflineQuickOrderProduct extends DataClass
    implements Insertable<OfflineQuickOrderProduct> {
  final int localId;
  final String customerId;
  final String dataType;
  final String? jsonBody;
  const OfflineQuickOrderProduct(
      {required this.localId,
      required this.customerId,
      required this.dataType,
      this.jsonBody});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['customer_id'] = Variable<String>(customerId);
    map['data_type'] = Variable<String>(dataType);
    if (!nullToAbsent || jsonBody != null) {
      map['json_body'] = Variable<String>(jsonBody);
    }
    return map;
  }

  OfflineQuickOrderProductsCompanion toCompanion(bool nullToAbsent) {
    return OfflineQuickOrderProductsCompanion(
      localId: Value(localId),
      customerId: Value(customerId),
      dataType: Value(dataType),
      jsonBody: jsonBody == null && nullToAbsent
          ? const Value.absent()
          : Value(jsonBody),
    );
  }

  factory OfflineQuickOrderProduct.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineQuickOrderProduct(
      localId: serializer.fromJson<int>(json['localId']),
      customerId: serializer.fromJson<String>(json['customerId']),
      dataType: serializer.fromJson<String>(json['dataType']),
      jsonBody: serializer.fromJson<String?>(json['jsonBody']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'customerId': serializer.toJson<String>(customerId),
      'dataType': serializer.toJson<String>(dataType),
      'jsonBody': serializer.toJson<String?>(jsonBody),
    };
  }

  OfflineQuickOrderProduct copyWith(
          {int? localId,
          String? customerId,
          String? dataType,
          Value<String?> jsonBody = const Value.absent()}) =>
      OfflineQuickOrderProduct(
        localId: localId ?? this.localId,
        customerId: customerId ?? this.customerId,
        dataType: dataType ?? this.dataType,
        jsonBody: jsonBody.present ? jsonBody.value : this.jsonBody,
      );
  OfflineQuickOrderProduct copyWithCompanion(
      OfflineQuickOrderProductsCompanion data) {
    return OfflineQuickOrderProduct(
      localId: data.localId.present ? data.localId.value : this.localId,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      jsonBody: data.jsonBody.present ? data.jsonBody.value : this.jsonBody,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineQuickOrderProduct(')
          ..write('localId: $localId, ')
          ..write('customerId: $customerId, ')
          ..write('dataType: $dataType, ')
          ..write('jsonBody: $jsonBody')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(localId, customerId, dataType, jsonBody);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineQuickOrderProduct &&
          other.localId == this.localId &&
          other.customerId == this.customerId &&
          other.dataType == this.dataType &&
          other.jsonBody == this.jsonBody);
}

class OfflineQuickOrderProductsCompanion
    extends UpdateCompanion<OfflineQuickOrderProduct> {
  final Value<int> localId;
  final Value<String> customerId;
  final Value<String> dataType;
  final Value<String?> jsonBody;
  const OfflineQuickOrderProductsCompanion({
    this.localId = const Value.absent(),
    this.customerId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.jsonBody = const Value.absent(),
  });
  OfflineQuickOrderProductsCompanion.insert({
    this.localId = const Value.absent(),
    required String customerId,
    this.dataType = const Value.absent(),
    this.jsonBody = const Value.absent(),
  }) : customerId = Value(customerId);
  static Insertable<OfflineQuickOrderProduct> custom({
    Expression<int>? localId,
    Expression<String>? customerId,
    Expression<String>? dataType,
    Expression<String>? jsonBody,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (customerId != null) 'customer_id': customerId,
      if (dataType != null) 'data_type': dataType,
      if (jsonBody != null) 'json_body': jsonBody,
    });
  }

  OfflineQuickOrderProductsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? customerId,
      Value<String>? dataType,
      Value<String?>? jsonBody}) {
    return OfflineQuickOrderProductsCompanion(
      localId: localId ?? this.localId,
      customerId: customerId ?? this.customerId,
      dataType: dataType ?? this.dataType,
      jsonBody: jsonBody ?? this.jsonBody,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (jsonBody.present) {
      map['json_body'] = Variable<String>(jsonBody.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineQuickOrderProductsCompanion(')
          ..write('localId: $localId, ')
          ..write('customerId: $customerId, ')
          ..write('dataType: $dataType, ')
          ..write('jsonBody: $jsonBody')
          ..write(')'))
        .toString();
  }
}

class $OfflineAlterationProductsTable extends OfflineAlterationProducts
    with TableInfo<$OfflineAlterationProductsTable, OfflineAlterationProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineAlterationProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Altproduct'));
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productNameMeta =
      const VerificationMeta('productName');
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
      'product_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frontImageMeta =
      const VerificationMeta('frontImage');
  @override
  late final GeneratedColumn<String> frontImage = GeneratedColumn<String>(
      'front_image', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _backImageMeta =
      const VerificationMeta('backImage');
  @override
  late final GeneratedColumn<String> backImage = GeneratedColumn<String>(
      'back_image', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _jsonBodyMeta =
      const VerificationMeta('jsonBody');
  @override
  late final GeneratedColumn<String> jsonBody = GeneratedColumn<String>(
      'json_body', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        dataType,
        customerId,
        productName,
        frontImage,
        backImage,
        jsonBody
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_alteration_products';
  @override
  VerificationContext validateIntegrity(
      Insertable<OfflineAlterationProduct> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
          _productNameMeta,
          productName.isAcceptableOrUnknown(
              data['product_name']!, _productNameMeta));
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('front_image')) {
      context.handle(
          _frontImageMeta,
          frontImage.isAcceptableOrUnknown(
              data['front_image']!, _frontImageMeta));
    }
    if (data.containsKey('back_image')) {
      context.handle(_backImageMeta,
          backImage.isAcceptableOrUnknown(data['back_image']!, _backImageMeta));
    }
    if (data.containsKey('json_body')) {
      context.handle(_jsonBodyMeta,
          jsonBody.isAcceptableOrUnknown(data['json_body']!, _jsonBodyMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  OfflineAlterationProduct map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineAlterationProduct(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
      productName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_name'])!,
      frontImage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}front_image']),
      backImage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}back_image']),
      jsonBody: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}json_body']),
    );
  }

  @override
  $OfflineAlterationProductsTable createAlias(String alias) {
    return $OfflineAlterationProductsTable(attachedDatabase, alias);
  }
}

class OfflineAlterationProduct extends DataClass
    implements Insertable<OfflineAlterationProduct> {
  final int localId;
  final String dataType;
  final String customerId;
  final String productName;
  final String? frontImage;
  final String? backImage;
  final String? jsonBody;
  const OfflineAlterationProduct(
      {required this.localId,
      required this.dataType,
      required this.customerId,
      required this.productName,
      this.frontImage,
      this.backImage,
      this.jsonBody});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['data_type'] = Variable<String>(dataType);
    map['customer_id'] = Variable<String>(customerId);
    map['product_name'] = Variable<String>(productName);
    if (!nullToAbsent || frontImage != null) {
      map['front_image'] = Variable<String>(frontImage);
    }
    if (!nullToAbsent || backImage != null) {
      map['back_image'] = Variable<String>(backImage);
    }
    if (!nullToAbsent || jsonBody != null) {
      map['json_body'] = Variable<String>(jsonBody);
    }
    return map;
  }

  OfflineAlterationProductsCompanion toCompanion(bool nullToAbsent) {
    return OfflineAlterationProductsCompanion(
      localId: Value(localId),
      dataType: Value(dataType),
      customerId: Value(customerId),
      productName: Value(productName),
      frontImage: frontImage == null && nullToAbsent
          ? const Value.absent()
          : Value(frontImage),
      backImage: backImage == null && nullToAbsent
          ? const Value.absent()
          : Value(backImage),
      jsonBody: jsonBody == null && nullToAbsent
          ? const Value.absent()
          : Value(jsonBody),
    );
  }

  factory OfflineAlterationProduct.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineAlterationProduct(
      localId: serializer.fromJson<int>(json['localId']),
      dataType: serializer.fromJson<String>(json['dataType']),
      customerId: serializer.fromJson<String>(json['customerId']),
      productName: serializer.fromJson<String>(json['productName']),
      frontImage: serializer.fromJson<String?>(json['frontImage']),
      backImage: serializer.fromJson<String?>(json['backImage']),
      jsonBody: serializer.fromJson<String?>(json['jsonBody']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'dataType': serializer.toJson<String>(dataType),
      'customerId': serializer.toJson<String>(customerId),
      'productName': serializer.toJson<String>(productName),
      'frontImage': serializer.toJson<String?>(frontImage),
      'backImage': serializer.toJson<String?>(backImage),
      'jsonBody': serializer.toJson<String?>(jsonBody),
    };
  }

  OfflineAlterationProduct copyWith(
          {int? localId,
          String? dataType,
          String? customerId,
          String? productName,
          Value<String?> frontImage = const Value.absent(),
          Value<String?> backImage = const Value.absent(),
          Value<String?> jsonBody = const Value.absent()}) =>
      OfflineAlterationProduct(
        localId: localId ?? this.localId,
        dataType: dataType ?? this.dataType,
        customerId: customerId ?? this.customerId,
        productName: productName ?? this.productName,
        frontImage: frontImage.present ? frontImage.value : this.frontImage,
        backImage: backImage.present ? backImage.value : this.backImage,
        jsonBody: jsonBody.present ? jsonBody.value : this.jsonBody,
      );
  OfflineAlterationProduct copyWithCompanion(
      OfflineAlterationProductsCompanion data) {
    return OfflineAlterationProduct(
      localId: data.localId.present ? data.localId.value : this.localId,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      productName:
          data.productName.present ? data.productName.value : this.productName,
      frontImage:
          data.frontImage.present ? data.frontImage.value : this.frontImage,
      backImage: data.backImage.present ? data.backImage.value : this.backImage,
      jsonBody: data.jsonBody.present ? data.jsonBody.value : this.jsonBody,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineAlterationProduct(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('productName: $productName, ')
          ..write('frontImage: $frontImage, ')
          ..write('backImage: $backImage, ')
          ..write('jsonBody: $jsonBody')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(localId, dataType, customerId, productName,
      frontImage, backImage, jsonBody);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineAlterationProduct &&
          other.localId == this.localId &&
          other.dataType == this.dataType &&
          other.customerId == this.customerId &&
          other.productName == this.productName &&
          other.frontImage == this.frontImage &&
          other.backImage == this.backImage &&
          other.jsonBody == this.jsonBody);
}

class OfflineAlterationProductsCompanion
    extends UpdateCompanion<OfflineAlterationProduct> {
  final Value<int> localId;
  final Value<String> dataType;
  final Value<String> customerId;
  final Value<String> productName;
  final Value<String?> frontImage;
  final Value<String?> backImage;
  final Value<String?> jsonBody;
  const OfflineAlterationProductsCompanion({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.customerId = const Value.absent(),
    this.productName = const Value.absent(),
    this.frontImage = const Value.absent(),
    this.backImage = const Value.absent(),
    this.jsonBody = const Value.absent(),
  });
  OfflineAlterationProductsCompanion.insert({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    required String customerId,
    required String productName,
    this.frontImage = const Value.absent(),
    this.backImage = const Value.absent(),
    this.jsonBody = const Value.absent(),
  })  : customerId = Value(customerId),
        productName = Value(productName);
  static Insertable<OfflineAlterationProduct> custom({
    Expression<int>? localId,
    Expression<String>? dataType,
    Expression<String>? customerId,
    Expression<String>? productName,
    Expression<String>? frontImage,
    Expression<String>? backImage,
    Expression<String>? jsonBody,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (dataType != null) 'data_type': dataType,
      if (customerId != null) 'customer_id': customerId,
      if (productName != null) 'product_name': productName,
      if (frontImage != null) 'front_image': frontImage,
      if (backImage != null) 'back_image': backImage,
      if (jsonBody != null) 'json_body': jsonBody,
    });
  }

  OfflineAlterationProductsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? dataType,
      Value<String>? customerId,
      Value<String>? productName,
      Value<String?>? frontImage,
      Value<String?>? backImage,
      Value<String?>? jsonBody}) {
    return OfflineAlterationProductsCompanion(
      localId: localId ?? this.localId,
      dataType: dataType ?? this.dataType,
      customerId: customerId ?? this.customerId,
      productName: productName ?? this.productName,
      frontImage: frontImage ?? this.frontImage,
      backImage: backImage ?? this.backImage,
      jsonBody: jsonBody ?? this.jsonBody,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (frontImage.present) {
      map['front_image'] = Variable<String>(frontImage.value);
    }
    if (backImage.present) {
      map['back_image'] = Variable<String>(backImage.value);
    }
    if (jsonBody.present) {
      map['json_body'] = Variable<String>(jsonBody.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineAlterationProductsCompanion(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('productName: $productName, ')
          ..write('frontImage: $frontImage, ')
          ..write('backImage: $backImage, ')
          ..write('jsonBody: $jsonBody')
          ..write(')'))
        .toString();
  }
}

class $OfflineProductMeasurementsTable extends OfflineProductMeasurements
    with
        TableInfo<$OfflineProductMeasurementsTable, OfflineProductMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineProductMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('custom_measurement'));
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _measurmentVoiceRecordingMeta =
      const VerificationMeta('measurmentVoiceRecording');
  @override
  late final GeneratedColumn<String> measurmentVoiceRecording =
      GeneratedColumn<String>('measurment_voice_recording', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _measurmentSizePreferenceMeta =
      const VerificationMeta('measurmentSizePreference');
  @override
  late final GeneratedColumn<String> measurmentSizePreference =
      GeneratedColumn<String>('measurment_size_preference', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _mesurmentsJsonMeta =
      const VerificationMeta('mesurmentsJson');
  @override
  late final GeneratedColumn<String> mesurmentsJson = GeneratedColumn<String>(
      'mesurments_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        dataType,
        productId,
        name,
        measurmentVoiceRecording,
        measurmentSizePreference,
        mesurmentsJson,
        customerId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_product_measurements';
  @override
  VerificationContext validateIntegrity(
      Insertable<OfflineProductMeasurement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('measurment_voice_recording')) {
      context.handle(
          _measurmentVoiceRecordingMeta,
          measurmentVoiceRecording.isAcceptableOrUnknown(
              data['measurment_voice_recording']!,
              _measurmentVoiceRecordingMeta));
    }
    if (data.containsKey('measurment_size_preference')) {
      context.handle(
          _measurmentSizePreferenceMeta,
          measurmentSizePreference.isAcceptableOrUnknown(
              data['measurment_size_preference']!,
              _measurmentSizePreferenceMeta));
    }
    if (data.containsKey('mesurments_json')) {
      context.handle(
          _mesurmentsJsonMeta,
          mesurmentsJson.isAcceptableOrUnknown(
              data['mesurments_json']!, _mesurmentsJsonMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  OfflineProductMeasurement map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineProductMeasurement(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      measurmentVoiceRecording: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}measurment_voice_recording']),
      measurmentSizePreference: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}measurment_size_preference']),
      mesurmentsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mesurments_json']),
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
    );
  }

  @override
  $OfflineProductMeasurementsTable createAlias(String alias) {
    return $OfflineProductMeasurementsTable(attachedDatabase, alias);
  }
}

class OfflineProductMeasurement extends DataClass
    implements Insertable<OfflineProductMeasurement> {
  final int localId;
  final String dataType;
  final String productId;
  final String? name;
  final String? measurmentVoiceRecording;
  final String? measurmentSizePreference;
  final String? mesurmentsJson;
  final String customerId;
  const OfflineProductMeasurement(
      {required this.localId,
      required this.dataType,
      required this.productId,
      this.name,
      this.measurmentVoiceRecording,
      this.measurmentSizePreference,
      this.mesurmentsJson,
      required this.customerId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['data_type'] = Variable<String>(dataType);
    map['product_id'] = Variable<String>(productId);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || measurmentVoiceRecording != null) {
      map['measurment_voice_recording'] =
          Variable<String>(measurmentVoiceRecording);
    }
    if (!nullToAbsent || measurmentSizePreference != null) {
      map['measurment_size_preference'] =
          Variable<String>(measurmentSizePreference);
    }
    if (!nullToAbsent || mesurmentsJson != null) {
      map['mesurments_json'] = Variable<String>(mesurmentsJson);
    }
    map['customer_id'] = Variable<String>(customerId);
    return map;
  }

  OfflineProductMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return OfflineProductMeasurementsCompanion(
      localId: Value(localId),
      dataType: Value(dataType),
      productId: Value(productId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      measurmentVoiceRecording: measurmentVoiceRecording == null && nullToAbsent
          ? const Value.absent()
          : Value(measurmentVoiceRecording),
      measurmentSizePreference: measurmentSizePreference == null && nullToAbsent
          ? const Value.absent()
          : Value(measurmentSizePreference),
      mesurmentsJson: mesurmentsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(mesurmentsJson),
      customerId: Value(customerId),
    );
  }

  factory OfflineProductMeasurement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineProductMeasurement(
      localId: serializer.fromJson<int>(json['localId']),
      dataType: serializer.fromJson<String>(json['dataType']),
      productId: serializer.fromJson<String>(json['productId']),
      name: serializer.fromJson<String?>(json['name']),
      measurmentVoiceRecording:
          serializer.fromJson<String?>(json['measurmentVoiceRecording']),
      measurmentSizePreference:
          serializer.fromJson<String?>(json['measurmentSizePreference']),
      mesurmentsJson: serializer.fromJson<String?>(json['mesurmentsJson']),
      customerId: serializer.fromJson<String>(json['customerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'dataType': serializer.toJson<String>(dataType),
      'productId': serializer.toJson<String>(productId),
      'name': serializer.toJson<String?>(name),
      'measurmentVoiceRecording':
          serializer.toJson<String?>(measurmentVoiceRecording),
      'measurmentSizePreference':
          serializer.toJson<String?>(measurmentSizePreference),
      'mesurmentsJson': serializer.toJson<String?>(mesurmentsJson),
      'customerId': serializer.toJson<String>(customerId),
    };
  }

  OfflineProductMeasurement copyWith(
          {int? localId,
          String? dataType,
          String? productId,
          Value<String?> name = const Value.absent(),
          Value<String?> measurmentVoiceRecording = const Value.absent(),
          Value<String?> measurmentSizePreference = const Value.absent(),
          Value<String?> mesurmentsJson = const Value.absent(),
          String? customerId}) =>
      OfflineProductMeasurement(
        localId: localId ?? this.localId,
        dataType: dataType ?? this.dataType,
        productId: productId ?? this.productId,
        name: name.present ? name.value : this.name,
        measurmentVoiceRecording: measurmentVoiceRecording.present
            ? measurmentVoiceRecording.value
            : this.measurmentVoiceRecording,
        measurmentSizePreference: measurmentSizePreference.present
            ? measurmentSizePreference.value
            : this.measurmentSizePreference,
        mesurmentsJson:
            mesurmentsJson.present ? mesurmentsJson.value : this.mesurmentsJson,
        customerId: customerId ?? this.customerId,
      );
  OfflineProductMeasurement copyWithCompanion(
      OfflineProductMeasurementsCompanion data) {
    return OfflineProductMeasurement(
      localId: data.localId.present ? data.localId.value : this.localId,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      productId: data.productId.present ? data.productId.value : this.productId,
      name: data.name.present ? data.name.value : this.name,
      measurmentVoiceRecording: data.measurmentVoiceRecording.present
          ? data.measurmentVoiceRecording.value
          : this.measurmentVoiceRecording,
      measurmentSizePreference: data.measurmentSizePreference.present
          ? data.measurmentSizePreference.value
          : this.measurmentSizePreference,
      mesurmentsJson: data.mesurmentsJson.present
          ? data.mesurmentsJson.value
          : this.mesurmentsJson,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineProductMeasurement(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('measurmentVoiceRecording: $measurmentVoiceRecording, ')
          ..write('measurmentSizePreference: $measurmentSizePreference, ')
          ..write('mesurmentsJson: $mesurmentsJson, ')
          ..write('customerId: $customerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      localId,
      dataType,
      productId,
      name,
      measurmentVoiceRecording,
      measurmentSizePreference,
      mesurmentsJson,
      customerId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineProductMeasurement &&
          other.localId == this.localId &&
          other.dataType == this.dataType &&
          other.productId == this.productId &&
          other.name == this.name &&
          other.measurmentVoiceRecording == this.measurmentVoiceRecording &&
          other.measurmentSizePreference == this.measurmentSizePreference &&
          other.mesurmentsJson == this.mesurmentsJson &&
          other.customerId == this.customerId);
}

class OfflineProductMeasurementsCompanion
    extends UpdateCompanion<OfflineProductMeasurement> {
  final Value<int> localId;
  final Value<String> dataType;
  final Value<String> productId;
  final Value<String?> name;
  final Value<String?> measurmentVoiceRecording;
  final Value<String?> measurmentSizePreference;
  final Value<String?> mesurmentsJson;
  final Value<String> customerId;
  const OfflineProductMeasurementsCompanion({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.measurmentVoiceRecording = const Value.absent(),
    this.measurmentSizePreference = const Value.absent(),
    this.mesurmentsJson = const Value.absent(),
    this.customerId = const Value.absent(),
  });
  OfflineProductMeasurementsCompanion.insert({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    required String productId,
    this.name = const Value.absent(),
    this.measurmentVoiceRecording = const Value.absent(),
    this.measurmentSizePreference = const Value.absent(),
    this.mesurmentsJson = const Value.absent(),
    required String customerId,
  })  : productId = Value(productId),
        customerId = Value(customerId);
  static Insertable<OfflineProductMeasurement> custom({
    Expression<int>? localId,
    Expression<String>? dataType,
    Expression<String>? productId,
    Expression<String>? name,
    Expression<String>? measurmentVoiceRecording,
    Expression<String>? measurmentSizePreference,
    Expression<String>? mesurmentsJson,
    Expression<String>? customerId,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (dataType != null) 'data_type': dataType,
      if (productId != null) 'product_id': productId,
      if (name != null) 'name': name,
      if (measurmentVoiceRecording != null)
        'measurment_voice_recording': measurmentVoiceRecording,
      if (measurmentSizePreference != null)
        'measurment_size_preference': measurmentSizePreference,
      if (mesurmentsJson != null) 'mesurments_json': mesurmentsJson,
      if (customerId != null) 'customer_id': customerId,
    });
  }

  OfflineProductMeasurementsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? dataType,
      Value<String>? productId,
      Value<String?>? name,
      Value<String?>? measurmentVoiceRecording,
      Value<String?>? measurmentSizePreference,
      Value<String?>? mesurmentsJson,
      Value<String>? customerId}) {
    return OfflineProductMeasurementsCompanion(
      localId: localId ?? this.localId,
      dataType: dataType ?? this.dataType,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      measurmentVoiceRecording:
          measurmentVoiceRecording ?? this.measurmentVoiceRecording,
      measurmentSizePreference:
          measurmentSizePreference ?? this.measurmentSizePreference,
      mesurmentsJson: mesurmentsJson ?? this.mesurmentsJson,
      customerId: customerId ?? this.customerId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (measurmentVoiceRecording.present) {
      map['measurment_voice_recording'] =
          Variable<String>(measurmentVoiceRecording.value);
    }
    if (measurmentSizePreference.present) {
      map['measurment_size_preference'] =
          Variable<String>(measurmentSizePreference.value);
    }
    if (mesurmentsJson.present) {
      map['mesurments_json'] = Variable<String>(mesurmentsJson.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineProductMeasurementsCompanion(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('measurmentVoiceRecording: $measurmentVoiceRecording, ')
          ..write('measurmentSizePreference: $measurmentSizePreference, ')
          ..write('mesurmentsJson: $mesurmentsJson, ')
          ..write('customerId: $customerId')
          ..write(')'))
        .toString();
  }
}

class $OfflineSpecialInstructionsTable extends OfflineSpecialInstructions
    with
        TableInfo<$OfflineSpecialInstructionsTable, OfflineSpecialInstruction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineSpecialInstructionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('special_instruction'));
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _instructionPhotosMeta =
      const VerificationMeta('instructionPhotos');
  @override
  late final GeneratedColumn<String> instructionPhotos =
      GeneratedColumn<String>('instruction_photos', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _instructionNotesMeta =
      const VerificationMeta('instructionNotes');
  @override
  late final GeneratedColumn<String> instructionNotes = GeneratedColumn<String>(
      'instruction_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _instructionHandNotesMeta =
      const VerificationMeta('instructionHandNotes');
  @override
  late final GeneratedColumn<String> instructionHandNotes =
      GeneratedColumn<String>('instruction_hand_notes', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _instructionVoiceMeta =
      const VerificationMeta('instructionVoice');
  @override
  late final GeneratedColumn<String> instructionVoice = GeneratedColumn<String>(
      'instruction_voice', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        dataType,
        customerId,
        productId,
        name,
        instructionPhotos,
        instructionNotes,
        instructionHandNotes,
        instructionVoice
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_special_instructions';
  @override
  VerificationContext validateIntegrity(
      Insertable<OfflineSpecialInstruction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('instruction_photos')) {
      context.handle(
          _instructionPhotosMeta,
          instructionPhotos.isAcceptableOrUnknown(
              data['instruction_photos']!, _instructionPhotosMeta));
    }
    if (data.containsKey('instruction_notes')) {
      context.handle(
          _instructionNotesMeta,
          instructionNotes.isAcceptableOrUnknown(
              data['instruction_notes']!, _instructionNotesMeta));
    }
    if (data.containsKey('instruction_hand_notes')) {
      context.handle(
          _instructionHandNotesMeta,
          instructionHandNotes.isAcceptableOrUnknown(
              data['instruction_hand_notes']!, _instructionHandNotesMeta));
    }
    if (data.containsKey('instruction_voice')) {
      context.handle(
          _instructionVoiceMeta,
          instructionVoice.isAcceptableOrUnknown(
              data['instruction_voice']!, _instructionVoiceMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  OfflineSpecialInstruction map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineSpecialInstruction(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id']),
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_id']),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      instructionPhotos: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}instruction_photos']),
      instructionNotes: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}instruction_notes']),
      instructionHandNotes: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}instruction_hand_notes']),
      instructionVoice: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}instruction_voice']),
    );
  }

  @override
  $OfflineSpecialInstructionsTable createAlias(String alias) {
    return $OfflineSpecialInstructionsTable(attachedDatabase, alias);
  }
}

class OfflineSpecialInstruction extends DataClass
    implements Insertable<OfflineSpecialInstruction> {
  final int localId;
  final String dataType;
  final String? customerId;
  final String? productId;
  final String? name;
  final String? instructionPhotos;
  final String? instructionNotes;
  final String? instructionHandNotes;
  final String? instructionVoice;
  const OfflineSpecialInstruction(
      {required this.localId,
      required this.dataType,
      this.customerId,
      this.productId,
      this.name,
      this.instructionPhotos,
      this.instructionNotes,
      this.instructionHandNotes,
      this.instructionVoice});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['data_type'] = Variable<String>(dataType);
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    if (!nullToAbsent || productId != null) {
      map['product_id'] = Variable<String>(productId);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || instructionPhotos != null) {
      map['instruction_photos'] = Variable<String>(instructionPhotos);
    }
    if (!nullToAbsent || instructionNotes != null) {
      map['instruction_notes'] = Variable<String>(instructionNotes);
    }
    if (!nullToAbsent || instructionHandNotes != null) {
      map['instruction_hand_notes'] = Variable<String>(instructionHandNotes);
    }
    if (!nullToAbsent || instructionVoice != null) {
      map['instruction_voice'] = Variable<String>(instructionVoice);
    }
    return map;
  }

  OfflineSpecialInstructionsCompanion toCompanion(bool nullToAbsent) {
    return OfflineSpecialInstructionsCompanion(
      localId: Value(localId),
      dataType: Value(dataType),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      productId: productId == null && nullToAbsent
          ? const Value.absent()
          : Value(productId),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      instructionPhotos: instructionPhotos == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionPhotos),
      instructionNotes: instructionNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionNotes),
      instructionHandNotes: instructionHandNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionHandNotes),
      instructionVoice: instructionVoice == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionVoice),
    );
  }

  factory OfflineSpecialInstruction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineSpecialInstruction(
      localId: serializer.fromJson<int>(json['localId']),
      dataType: serializer.fromJson<String>(json['dataType']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      productId: serializer.fromJson<String?>(json['productId']),
      name: serializer.fromJson<String?>(json['name']),
      instructionPhotos:
          serializer.fromJson<String?>(json['instructionPhotos']),
      instructionNotes: serializer.fromJson<String?>(json['instructionNotes']),
      instructionHandNotes:
          serializer.fromJson<String?>(json['instructionHandNotes']),
      instructionVoice: serializer.fromJson<String?>(json['instructionVoice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'dataType': serializer.toJson<String>(dataType),
      'customerId': serializer.toJson<String?>(customerId),
      'productId': serializer.toJson<String?>(productId),
      'name': serializer.toJson<String?>(name),
      'instructionPhotos': serializer.toJson<String?>(instructionPhotos),
      'instructionNotes': serializer.toJson<String?>(instructionNotes),
      'instructionHandNotes': serializer.toJson<String?>(instructionHandNotes),
      'instructionVoice': serializer.toJson<String?>(instructionVoice),
    };
  }

  OfflineSpecialInstruction copyWith(
          {int? localId,
          String? dataType,
          Value<String?> customerId = const Value.absent(),
          Value<String?> productId = const Value.absent(),
          Value<String?> name = const Value.absent(),
          Value<String?> instructionPhotos = const Value.absent(),
          Value<String?> instructionNotes = const Value.absent(),
          Value<String?> instructionHandNotes = const Value.absent(),
          Value<String?> instructionVoice = const Value.absent()}) =>
      OfflineSpecialInstruction(
        localId: localId ?? this.localId,
        dataType: dataType ?? this.dataType,
        customerId: customerId.present ? customerId.value : this.customerId,
        productId: productId.present ? productId.value : this.productId,
        name: name.present ? name.value : this.name,
        instructionPhotos: instructionPhotos.present
            ? instructionPhotos.value
            : this.instructionPhotos,
        instructionNotes: instructionNotes.present
            ? instructionNotes.value
            : this.instructionNotes,
        instructionHandNotes: instructionHandNotes.present
            ? instructionHandNotes.value
            : this.instructionHandNotes,
        instructionVoice: instructionVoice.present
            ? instructionVoice.value
            : this.instructionVoice,
      );
  OfflineSpecialInstruction copyWithCompanion(
      OfflineSpecialInstructionsCompanion data) {
    return OfflineSpecialInstruction(
      localId: data.localId.present ? data.localId.value : this.localId,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      productId: data.productId.present ? data.productId.value : this.productId,
      name: data.name.present ? data.name.value : this.name,
      instructionPhotos: data.instructionPhotos.present
          ? data.instructionPhotos.value
          : this.instructionPhotos,
      instructionNotes: data.instructionNotes.present
          ? data.instructionNotes.value
          : this.instructionNotes,
      instructionHandNotes: data.instructionHandNotes.present
          ? data.instructionHandNotes.value
          : this.instructionHandNotes,
      instructionVoice: data.instructionVoice.present
          ? data.instructionVoice.value
          : this.instructionVoice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineSpecialInstruction(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('instructionPhotos: $instructionPhotos, ')
          ..write('instructionNotes: $instructionNotes, ')
          ..write('instructionHandNotes: $instructionHandNotes, ')
          ..write('instructionVoice: $instructionVoice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      localId,
      dataType,
      customerId,
      productId,
      name,
      instructionPhotos,
      instructionNotes,
      instructionHandNotes,
      instructionVoice);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineSpecialInstruction &&
          other.localId == this.localId &&
          other.dataType == this.dataType &&
          other.customerId == this.customerId &&
          other.productId == this.productId &&
          other.name == this.name &&
          other.instructionPhotos == this.instructionPhotos &&
          other.instructionNotes == this.instructionNotes &&
          other.instructionHandNotes == this.instructionHandNotes &&
          other.instructionVoice == this.instructionVoice);
}

class OfflineSpecialInstructionsCompanion
    extends UpdateCompanion<OfflineSpecialInstruction> {
  final Value<int> localId;
  final Value<String> dataType;
  final Value<String?> customerId;
  final Value<String?> productId;
  final Value<String?> name;
  final Value<String?> instructionPhotos;
  final Value<String?> instructionNotes;
  final Value<String?> instructionHandNotes;
  final Value<String?> instructionVoice;
  const OfflineSpecialInstructionsCompanion({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.customerId = const Value.absent(),
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.instructionPhotos = const Value.absent(),
    this.instructionNotes = const Value.absent(),
    this.instructionHandNotes = const Value.absent(),
    this.instructionVoice = const Value.absent(),
  });
  OfflineSpecialInstructionsCompanion.insert({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.customerId = const Value.absent(),
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.instructionPhotos = const Value.absent(),
    this.instructionNotes = const Value.absent(),
    this.instructionHandNotes = const Value.absent(),
    this.instructionVoice = const Value.absent(),
  });
  static Insertable<OfflineSpecialInstruction> custom({
    Expression<int>? localId,
    Expression<String>? dataType,
    Expression<String>? customerId,
    Expression<String>? productId,
    Expression<String>? name,
    Expression<String>? instructionPhotos,
    Expression<String>? instructionNotes,
    Expression<String>? instructionHandNotes,
    Expression<String>? instructionVoice,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (dataType != null) 'data_type': dataType,
      if (customerId != null) 'customer_id': customerId,
      if (productId != null) 'product_id': productId,
      if (name != null) 'name': name,
      if (instructionPhotos != null) 'instruction_photos': instructionPhotos,
      if (instructionNotes != null) 'instruction_notes': instructionNotes,
      if (instructionHandNotes != null)
        'instruction_hand_notes': instructionHandNotes,
      if (instructionVoice != null) 'instruction_voice': instructionVoice,
    });
  }

  OfflineSpecialInstructionsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? dataType,
      Value<String?>? customerId,
      Value<String?>? productId,
      Value<String?>? name,
      Value<String?>? instructionPhotos,
      Value<String?>? instructionNotes,
      Value<String?>? instructionHandNotes,
      Value<String?>? instructionVoice}) {
    return OfflineSpecialInstructionsCompanion(
      localId: localId ?? this.localId,
      dataType: dataType ?? this.dataType,
      customerId: customerId ?? this.customerId,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      instructionPhotos: instructionPhotos ?? this.instructionPhotos,
      instructionNotes: instructionNotes ?? this.instructionNotes,
      instructionHandNotes: instructionHandNotes ?? this.instructionHandNotes,
      instructionVoice: instructionVoice ?? this.instructionVoice,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (instructionPhotos.present) {
      map['instruction_photos'] = Variable<String>(instructionPhotos.value);
    }
    if (instructionNotes.present) {
      map['instruction_notes'] = Variable<String>(instructionNotes.value);
    }
    if (instructionHandNotes.present) {
      map['instruction_hand_notes'] =
          Variable<String>(instructionHandNotes.value);
    }
    if (instructionVoice.present) {
      map['instruction_voice'] = Variable<String>(instructionVoice.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineSpecialInstructionsCompanion(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('instructionPhotos: $instructionPhotos, ')
          ..write('instructionNotes: $instructionNotes, ')
          ..write('instructionHandNotes: $instructionHandNotes, ')
          ..write('instructionVoice: $instructionVoice')
          ..write(')'))
        .toString();
  }
}

class $ReadyMadeProductsTable extends ReadyMadeProducts
    with TableInfo<$ReadyMadeProductsTable, ReadyMadeProduct> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadyMadeProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ReadyMadeProducts'));
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
      'gender', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 20),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _productNameMeta =
      const VerificationMeta('productName');
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
      'product_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _readymadeProductImageMeta =
      const VerificationMeta('readymadeProductImage');
  @override
  late final GeneratedColumn<String> readymadeProductImage =
      GeneratedColumn<String>('readymade_product_image', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _productNumberMeta =
      const VerificationMeta('productNumber');
  @override
  late final GeneratedColumn<String> productNumber = GeneratedColumn<String>(
      'product_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _productPriceMeta =
      const VerificationMeta('productPrice');
  @override
  late final GeneratedColumn<double> productPrice = GeneratedColumn<double>(
      'product_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _sizeJsonMeta =
      const VerificationMeta('sizeJson');
  @override
  late final GeneratedColumn<String> sizeJson = GeneratedColumn<String>(
      'size_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        dataType,
        customerId,
        gender,
        productName,
        readymadeProductImage,
        productNumber,
        productPrice,
        sizeJson,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ready_made_products';
  @override
  VerificationContext validateIntegrity(Insertable<ReadyMadeProduct> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(_genderMeta,
          gender.isAcceptableOrUnknown(data['gender']!, _genderMeta));
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
          _productNameMeta,
          productName.isAcceptableOrUnknown(
              data['product_name']!, _productNameMeta));
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('readymade_product_image')) {
      context.handle(
          _readymadeProductImageMeta,
          readymadeProductImage.isAcceptableOrUnknown(
              data['readymade_product_image']!, _readymadeProductImageMeta));
    }
    if (data.containsKey('product_number')) {
      context.handle(
          _productNumberMeta,
          productNumber.isAcceptableOrUnknown(
              data['product_number']!, _productNumberMeta));
    }
    if (data.containsKey('product_price')) {
      context.handle(
          _productPriceMeta,
          productPrice.isAcceptableOrUnknown(
              data['product_price']!, _productPriceMeta));
    }
    if (data.containsKey('size_json')) {
      context.handle(_sizeJsonMeta,
          sizeJson.isAcceptableOrUnknown(data['size_json']!, _sizeJsonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  ReadyMadeProduct map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadyMadeProduct(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
      gender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gender'])!,
      productName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_name'])!,
      readymadeProductImage: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}readymade_product_image']),
      productNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_number']),
      productPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}product_price']),
      sizeJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}size_json']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ReadyMadeProductsTable createAlias(String alias) {
    return $ReadyMadeProductsTable(attachedDatabase, alias);
  }
}

class ReadyMadeProduct extends DataClass
    implements Insertable<ReadyMadeProduct> {
  final int localId;
  final String dataType;
  final String customerId;
  final String gender;
  final String productName;
  final String? readymadeProductImage;
  final String? productNumber;
  final double? productPrice;
  final String? sizeJson;
  final DateTime createdAt;
  const ReadyMadeProduct(
      {required this.localId,
      required this.dataType,
      required this.customerId,
      required this.gender,
      required this.productName,
      this.readymadeProductImage,
      this.productNumber,
      this.productPrice,
      this.sizeJson,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['data_type'] = Variable<String>(dataType);
    map['customer_id'] = Variable<String>(customerId);
    map['gender'] = Variable<String>(gender);
    map['product_name'] = Variable<String>(productName);
    if (!nullToAbsent || readymadeProductImage != null) {
      map['readymade_product_image'] = Variable<String>(readymadeProductImage);
    }
    if (!nullToAbsent || productNumber != null) {
      map['product_number'] = Variable<String>(productNumber);
    }
    if (!nullToAbsent || productPrice != null) {
      map['product_price'] = Variable<double>(productPrice);
    }
    if (!nullToAbsent || sizeJson != null) {
      map['size_json'] = Variable<String>(sizeJson);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReadyMadeProductsCompanion toCompanion(bool nullToAbsent) {
    return ReadyMadeProductsCompanion(
      localId: Value(localId),
      dataType: Value(dataType),
      customerId: Value(customerId),
      gender: Value(gender),
      productName: Value(productName),
      readymadeProductImage: readymadeProductImage == null && nullToAbsent
          ? const Value.absent()
          : Value(readymadeProductImage),
      productNumber: productNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(productNumber),
      productPrice: productPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(productPrice),
      sizeJson: sizeJson == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeJson),
      createdAt: Value(createdAt),
    );
  }

  factory ReadyMadeProduct.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadyMadeProduct(
      localId: serializer.fromJson<int>(json['localId']),
      dataType: serializer.fromJson<String>(json['dataType']),
      customerId: serializer.fromJson<String>(json['customerId']),
      gender: serializer.fromJson<String>(json['gender']),
      productName: serializer.fromJson<String>(json['productName']),
      readymadeProductImage:
          serializer.fromJson<String?>(json['readymadeProductImage']),
      productNumber: serializer.fromJson<String?>(json['productNumber']),
      productPrice: serializer.fromJson<double?>(json['productPrice']),
      sizeJson: serializer.fromJson<String?>(json['sizeJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'dataType': serializer.toJson<String>(dataType),
      'customerId': serializer.toJson<String>(customerId),
      'gender': serializer.toJson<String>(gender),
      'productName': serializer.toJson<String>(productName),
      'readymadeProductImage':
          serializer.toJson<String?>(readymadeProductImage),
      'productNumber': serializer.toJson<String?>(productNumber),
      'productPrice': serializer.toJson<double?>(productPrice),
      'sizeJson': serializer.toJson<String?>(sizeJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReadyMadeProduct copyWith(
          {int? localId,
          String? dataType,
          String? customerId,
          String? gender,
          String? productName,
          Value<String?> readymadeProductImage = const Value.absent(),
          Value<String?> productNumber = const Value.absent(),
          Value<double?> productPrice = const Value.absent(),
          Value<String?> sizeJson = const Value.absent(),
          DateTime? createdAt}) =>
      ReadyMadeProduct(
        localId: localId ?? this.localId,
        dataType: dataType ?? this.dataType,
        customerId: customerId ?? this.customerId,
        gender: gender ?? this.gender,
        productName: productName ?? this.productName,
        readymadeProductImage: readymadeProductImage.present
            ? readymadeProductImage.value
            : this.readymadeProductImage,
        productNumber:
            productNumber.present ? productNumber.value : this.productNumber,
        productPrice:
            productPrice.present ? productPrice.value : this.productPrice,
        sizeJson: sizeJson.present ? sizeJson.value : this.sizeJson,
        createdAt: createdAt ?? this.createdAt,
      );
  ReadyMadeProduct copyWithCompanion(ReadyMadeProductsCompanion data) {
    return ReadyMadeProduct(
      localId: data.localId.present ? data.localId.value : this.localId,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      gender: data.gender.present ? data.gender.value : this.gender,
      productName:
          data.productName.present ? data.productName.value : this.productName,
      readymadeProductImage: data.readymadeProductImage.present
          ? data.readymadeProductImage.value
          : this.readymadeProductImage,
      productNumber: data.productNumber.present
          ? data.productNumber.value
          : this.productNumber,
      productPrice: data.productPrice.present
          ? data.productPrice.value
          : this.productPrice,
      sizeJson: data.sizeJson.present ? data.sizeJson.value : this.sizeJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadyMadeProduct(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('gender: $gender, ')
          ..write('productName: $productName, ')
          ..write('readymadeProductImage: $readymadeProductImage, ')
          ..write('productNumber: $productNumber, ')
          ..write('productPrice: $productPrice, ')
          ..write('sizeJson: $sizeJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      localId,
      dataType,
      customerId,
      gender,
      productName,
      readymadeProductImage,
      productNumber,
      productPrice,
      sizeJson,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadyMadeProduct &&
          other.localId == this.localId &&
          other.dataType == this.dataType &&
          other.customerId == this.customerId &&
          other.gender == this.gender &&
          other.productName == this.productName &&
          other.readymadeProductImage == this.readymadeProductImage &&
          other.productNumber == this.productNumber &&
          other.productPrice == this.productPrice &&
          other.sizeJson == this.sizeJson &&
          other.createdAt == this.createdAt);
}

class ReadyMadeProductsCompanion extends UpdateCompanion<ReadyMadeProduct> {
  final Value<int> localId;
  final Value<String> dataType;
  final Value<String> customerId;
  final Value<String> gender;
  final Value<String> productName;
  final Value<String?> readymadeProductImage;
  final Value<String?> productNumber;
  final Value<double?> productPrice;
  final Value<String?> sizeJson;
  final Value<DateTime> createdAt;
  const ReadyMadeProductsCompanion({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.customerId = const Value.absent(),
    this.gender = const Value.absent(),
    this.productName = const Value.absent(),
    this.readymadeProductImage = const Value.absent(),
    this.productNumber = const Value.absent(),
    this.productPrice = const Value.absent(),
    this.sizeJson = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReadyMadeProductsCompanion.insert({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    required String customerId,
    required String gender,
    required String productName,
    this.readymadeProductImage = const Value.absent(),
    this.productNumber = const Value.absent(),
    this.productPrice = const Value.absent(),
    this.sizeJson = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : customerId = Value(customerId),
        gender = Value(gender),
        productName = Value(productName);
  static Insertable<ReadyMadeProduct> custom({
    Expression<int>? localId,
    Expression<String>? dataType,
    Expression<String>? customerId,
    Expression<String>? gender,
    Expression<String>? productName,
    Expression<String>? readymadeProductImage,
    Expression<String>? productNumber,
    Expression<double>? productPrice,
    Expression<String>? sizeJson,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (dataType != null) 'data_type': dataType,
      if (customerId != null) 'customer_id': customerId,
      if (gender != null) 'gender': gender,
      if (productName != null) 'product_name': productName,
      if (readymadeProductImage != null)
        'readymade_product_image': readymadeProductImage,
      if (productNumber != null) 'product_number': productNumber,
      if (productPrice != null) 'product_price': productPrice,
      if (sizeJson != null) 'size_json': sizeJson,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReadyMadeProductsCompanion copyWith(
      {Value<int>? localId,
      Value<String>? dataType,
      Value<String>? customerId,
      Value<String>? gender,
      Value<String>? productName,
      Value<String?>? readymadeProductImage,
      Value<String?>? productNumber,
      Value<double?>? productPrice,
      Value<String?>? sizeJson,
      Value<DateTime>? createdAt}) {
    return ReadyMadeProductsCompanion(
      localId: localId ?? this.localId,
      dataType: dataType ?? this.dataType,
      customerId: customerId ?? this.customerId,
      gender: gender ?? this.gender,
      productName: productName ?? this.productName,
      readymadeProductImage:
          readymadeProductImage ?? this.readymadeProductImage,
      productNumber: productNumber ?? this.productNumber,
      productPrice: productPrice ?? this.productPrice,
      sizeJson: sizeJson ?? this.sizeJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (readymadeProductImage.present) {
      map['readymade_product_image'] =
          Variable<String>(readymadeProductImage.value);
    }
    if (productNumber.present) {
      map['product_number'] = Variable<String>(productNumber.value);
    }
    if (productPrice.present) {
      map['product_price'] = Variable<double>(productPrice.value);
    }
    if (sizeJson.present) {
      map['size_json'] = Variable<String>(sizeJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadyMadeProductsCompanion(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('gender: $gender, ')
          ..write('productName: $productName, ')
          ..write('readymadeProductImage: $readymadeProductImage, ')
          ..write('productNumber: $productNumber, ')
          ..write('productPrice: $productPrice, ')
          ..write('sizeJson: $sizeJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReadyMadeAccessoriesTable extends ReadyMadeAccessories
    with TableInfo<$ReadyMadeAccessoriesTable, ReadyMadeAccessory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadyMadeAccessoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta =
      const VerificationMeta('localId');
  @override
  late final GeneratedColumn<int> localId = GeneratedColumn<int>(
      'local_id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dataTypeMeta =
      const VerificationMeta('dataType');
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
      'data_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ReadyMadeAccessories'));
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
      'gender', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _accessoriesNameMeta =
      const VerificationMeta('accessoriesName');
  @override
  late final GeneratedColumn<String> accessoriesName = GeneratedColumn<String>(
      'accessories_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _readymadeAccessoriesImageMeta =
      const VerificationMeta('readymadeAccessoriesImage');
  @override
  late final GeneratedColumn<String> readymadeAccessoriesImage =
      GeneratedColumn<String>('readymade_accessories_image', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _accessoriesNumberMeta =
      const VerificationMeta('accessoriesNumber');
  @override
  late final GeneratedColumn<String> accessoriesNumber =
      GeneratedColumn<String>('accessories_number', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _accessoriesPriceMeta =
      const VerificationMeta('accessoriesPrice');
  @override
  late final GeneratedColumn<double> accessoriesPrice = GeneratedColumn<double>(
      'accessories_price', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        localId,
        dataType,
        customerId,
        gender,
        accessoriesName,
        readymadeAccessoriesImage,
        accessoriesNumber,
        accessoriesPrice,
        quantity,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ready_made_accessories';
  @override
  VerificationContext validateIntegrity(Insertable<ReadyMadeAccessory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(_localIdMeta,
          localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta));
    }
    if (data.containsKey('data_type')) {
      context.handle(_dataTypeMeta,
          dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(_genderMeta,
          gender.isAcceptableOrUnknown(data['gender']!, _genderMeta));
    }
    if (data.containsKey('accessories_name')) {
      context.handle(
          _accessoriesNameMeta,
          accessoriesName.isAcceptableOrUnknown(
              data['accessories_name']!, _accessoriesNameMeta));
    }
    if (data.containsKey('readymade_accessories_image')) {
      context.handle(
          _readymadeAccessoriesImageMeta,
          readymadeAccessoriesImage.isAcceptableOrUnknown(
              data['readymade_accessories_image']!,
              _readymadeAccessoriesImageMeta));
    }
    if (data.containsKey('accessories_number')) {
      context.handle(
          _accessoriesNumberMeta,
          accessoriesNumber.isAcceptableOrUnknown(
              data['accessories_number']!, _accessoriesNumberMeta));
    }
    if (data.containsKey('accessories_price')) {
      context.handle(
          _accessoriesPriceMeta,
          accessoriesPrice.isAcceptableOrUnknown(
              data['accessories_price']!, _accessoriesPriceMeta));
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  ReadyMadeAccessory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadyMadeAccessory(
      localId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}local_id'])!,
      dataType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_type'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id'])!,
      gender: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gender']),
      accessoriesName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}accessories_name']),
      readymadeAccessoriesImage: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}readymade_accessories_image']),
      accessoriesNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}accessories_number']),
      accessoriesPrice: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}accessories_price']),
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ReadyMadeAccessoriesTable createAlias(String alias) {
    return $ReadyMadeAccessoriesTable(attachedDatabase, alias);
  }
}

class ReadyMadeAccessory extends DataClass
    implements Insertable<ReadyMadeAccessory> {
  final int localId;
  final String dataType;
  final String customerId;
  final String? gender;
  final String? accessoriesName;
  final String? readymadeAccessoriesImage;
  final String? accessoriesNumber;
  final double? accessoriesPrice;
  final int? quantity;
  final DateTime createdAt;
  const ReadyMadeAccessory(
      {required this.localId,
      required this.dataType,
      required this.customerId,
      this.gender,
      this.accessoriesName,
      this.readymadeAccessoriesImage,
      this.accessoriesNumber,
      this.accessoriesPrice,
      this.quantity,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<int>(localId);
    map['data_type'] = Variable<String>(dataType);
    map['customer_id'] = Variable<String>(customerId);
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || accessoriesName != null) {
      map['accessories_name'] = Variable<String>(accessoriesName);
    }
    if (!nullToAbsent || readymadeAccessoriesImage != null) {
      map['readymade_accessories_image'] =
          Variable<String>(readymadeAccessoriesImage);
    }
    if (!nullToAbsent || accessoriesNumber != null) {
      map['accessories_number'] = Variable<String>(accessoriesNumber);
    }
    if (!nullToAbsent || accessoriesPrice != null) {
      map['accessories_price'] = Variable<double>(accessoriesPrice);
    }
    if (!nullToAbsent || quantity != null) {
      map['quantity'] = Variable<int>(quantity);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReadyMadeAccessoriesCompanion toCompanion(bool nullToAbsent) {
    return ReadyMadeAccessoriesCompanion(
      localId: Value(localId),
      dataType: Value(dataType),
      customerId: Value(customerId),
      gender:
          gender == null && nullToAbsent ? const Value.absent() : Value(gender),
      accessoriesName: accessoriesName == null && nullToAbsent
          ? const Value.absent()
          : Value(accessoriesName),
      readymadeAccessoriesImage:
          readymadeAccessoriesImage == null && nullToAbsent
              ? const Value.absent()
              : Value(readymadeAccessoriesImage),
      accessoriesNumber: accessoriesNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(accessoriesNumber),
      accessoriesPrice: accessoriesPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(accessoriesPrice),
      quantity: quantity == null && nullToAbsent
          ? const Value.absent()
          : Value(quantity),
      createdAt: Value(createdAt),
    );
  }

  factory ReadyMadeAccessory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadyMadeAccessory(
      localId: serializer.fromJson<int>(json['localId']),
      dataType: serializer.fromJson<String>(json['dataType']),
      customerId: serializer.fromJson<String>(json['customerId']),
      gender: serializer.fromJson<String?>(json['gender']),
      accessoriesName: serializer.fromJson<String?>(json['accessoriesName']),
      readymadeAccessoriesImage:
          serializer.fromJson<String?>(json['readymadeAccessoriesImage']),
      accessoriesNumber:
          serializer.fromJson<String?>(json['accessoriesNumber']),
      accessoriesPrice: serializer.fromJson<double?>(json['accessoriesPrice']),
      quantity: serializer.fromJson<int?>(json['quantity']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<int>(localId),
      'dataType': serializer.toJson<String>(dataType),
      'customerId': serializer.toJson<String>(customerId),
      'gender': serializer.toJson<String?>(gender),
      'accessoriesName': serializer.toJson<String?>(accessoriesName),
      'readymadeAccessoriesImage':
          serializer.toJson<String?>(readymadeAccessoriesImage),
      'accessoriesNumber': serializer.toJson<String?>(accessoriesNumber),
      'accessoriesPrice': serializer.toJson<double?>(accessoriesPrice),
      'quantity': serializer.toJson<int?>(quantity),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReadyMadeAccessory copyWith(
          {int? localId,
          String? dataType,
          String? customerId,
          Value<String?> gender = const Value.absent(),
          Value<String?> accessoriesName = const Value.absent(),
          Value<String?> readymadeAccessoriesImage = const Value.absent(),
          Value<String?> accessoriesNumber = const Value.absent(),
          Value<double?> accessoriesPrice = const Value.absent(),
          Value<int?> quantity = const Value.absent(),
          DateTime? createdAt}) =>
      ReadyMadeAccessory(
        localId: localId ?? this.localId,
        dataType: dataType ?? this.dataType,
        customerId: customerId ?? this.customerId,
        gender: gender.present ? gender.value : this.gender,
        accessoriesName: accessoriesName.present
            ? accessoriesName.value
            : this.accessoriesName,
        readymadeAccessoriesImage: readymadeAccessoriesImage.present
            ? readymadeAccessoriesImage.value
            : this.readymadeAccessoriesImage,
        accessoriesNumber: accessoriesNumber.present
            ? accessoriesNumber.value
            : this.accessoriesNumber,
        accessoriesPrice: accessoriesPrice.present
            ? accessoriesPrice.value
            : this.accessoriesPrice,
        quantity: quantity.present ? quantity.value : this.quantity,
        createdAt: createdAt ?? this.createdAt,
      );
  ReadyMadeAccessory copyWithCompanion(ReadyMadeAccessoriesCompanion data) {
    return ReadyMadeAccessory(
      localId: data.localId.present ? data.localId.value : this.localId,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      gender: data.gender.present ? data.gender.value : this.gender,
      accessoriesName: data.accessoriesName.present
          ? data.accessoriesName.value
          : this.accessoriesName,
      readymadeAccessoriesImage: data.readymadeAccessoriesImage.present
          ? data.readymadeAccessoriesImage.value
          : this.readymadeAccessoriesImage,
      accessoriesNumber: data.accessoriesNumber.present
          ? data.accessoriesNumber.value
          : this.accessoriesNumber,
      accessoriesPrice: data.accessoriesPrice.present
          ? data.accessoriesPrice.value
          : this.accessoriesPrice,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadyMadeAccessory(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('gender: $gender, ')
          ..write('accessoriesName: $accessoriesName, ')
          ..write('readymadeAccessoriesImage: $readymadeAccessoriesImage, ')
          ..write('accessoriesNumber: $accessoriesNumber, ')
          ..write('accessoriesPrice: $accessoriesPrice, ')
          ..write('quantity: $quantity, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      localId,
      dataType,
      customerId,
      gender,
      accessoriesName,
      readymadeAccessoriesImage,
      accessoriesNumber,
      accessoriesPrice,
      quantity,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadyMadeAccessory &&
          other.localId == this.localId &&
          other.dataType == this.dataType &&
          other.customerId == this.customerId &&
          other.gender == this.gender &&
          other.accessoriesName == this.accessoriesName &&
          other.readymadeAccessoriesImage == this.readymadeAccessoriesImage &&
          other.accessoriesNumber == this.accessoriesNumber &&
          other.accessoriesPrice == this.accessoriesPrice &&
          other.quantity == this.quantity &&
          other.createdAt == this.createdAt);
}

class ReadyMadeAccessoriesCompanion
    extends UpdateCompanion<ReadyMadeAccessory> {
  final Value<int> localId;
  final Value<String> dataType;
  final Value<String> customerId;
  final Value<String?> gender;
  final Value<String?> accessoriesName;
  final Value<String?> readymadeAccessoriesImage;
  final Value<String?> accessoriesNumber;
  final Value<double?> accessoriesPrice;
  final Value<int?> quantity;
  final Value<DateTime> createdAt;
  const ReadyMadeAccessoriesCompanion({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    this.customerId = const Value.absent(),
    this.gender = const Value.absent(),
    this.accessoriesName = const Value.absent(),
    this.readymadeAccessoriesImage = const Value.absent(),
    this.accessoriesNumber = const Value.absent(),
    this.accessoriesPrice = const Value.absent(),
    this.quantity = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReadyMadeAccessoriesCompanion.insert({
    this.localId = const Value.absent(),
    this.dataType = const Value.absent(),
    required String customerId,
    this.gender = const Value.absent(),
    this.accessoriesName = const Value.absent(),
    this.readymadeAccessoriesImage = const Value.absent(),
    this.accessoriesNumber = const Value.absent(),
    this.accessoriesPrice = const Value.absent(),
    this.quantity = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : customerId = Value(customerId);
  static Insertable<ReadyMadeAccessory> custom({
    Expression<int>? localId,
    Expression<String>? dataType,
    Expression<String>? customerId,
    Expression<String>? gender,
    Expression<String>? accessoriesName,
    Expression<String>? readymadeAccessoriesImage,
    Expression<String>? accessoriesNumber,
    Expression<double>? accessoriesPrice,
    Expression<int>? quantity,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (dataType != null) 'data_type': dataType,
      if (customerId != null) 'customer_id': customerId,
      if (gender != null) 'gender': gender,
      if (accessoriesName != null) 'accessories_name': accessoriesName,
      if (readymadeAccessoriesImage != null)
        'readymade_accessories_image': readymadeAccessoriesImage,
      if (accessoriesNumber != null) 'accessories_number': accessoriesNumber,
      if (accessoriesPrice != null) 'accessories_price': accessoriesPrice,
      if (quantity != null) 'quantity': quantity,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReadyMadeAccessoriesCompanion copyWith(
      {Value<int>? localId,
      Value<String>? dataType,
      Value<String>? customerId,
      Value<String?>? gender,
      Value<String?>? accessoriesName,
      Value<String?>? readymadeAccessoriesImage,
      Value<String?>? accessoriesNumber,
      Value<double?>? accessoriesPrice,
      Value<int?>? quantity,
      Value<DateTime>? createdAt}) {
    return ReadyMadeAccessoriesCompanion(
      localId: localId ?? this.localId,
      dataType: dataType ?? this.dataType,
      customerId: customerId ?? this.customerId,
      gender: gender ?? this.gender,
      accessoriesName: accessoriesName ?? this.accessoriesName,
      readymadeAccessoriesImage:
          readymadeAccessoriesImage ?? this.readymadeAccessoriesImage,
      accessoriesNumber: accessoriesNumber ?? this.accessoriesNumber,
      accessoriesPrice: accessoriesPrice ?? this.accessoriesPrice,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<int>(localId.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (accessoriesName.present) {
      map['accessories_name'] = Variable<String>(accessoriesName.value);
    }
    if (readymadeAccessoriesImage.present) {
      map['readymade_accessories_image'] =
          Variable<String>(readymadeAccessoriesImage.value);
    }
    if (accessoriesNumber.present) {
      map['accessories_number'] = Variable<String>(accessoriesNumber.value);
    }
    if (accessoriesPrice.present) {
      map['accessories_price'] = Variable<double>(accessoriesPrice.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadyMadeAccessoriesCompanion(')
          ..write('localId: $localId, ')
          ..write('dataType: $dataType, ')
          ..write('customerId: $customerId, ')
          ..write('gender: $gender, ')
          ..write('accessoriesName: $accessoriesName, ')
          ..write('readymadeAccessoriesImage: $readymadeAccessoriesImage, ')
          ..write('accessoriesNumber: $accessoriesNumber, ')
          ..write('accessoriesPrice: $accessoriesPrice, ')
          ..write('quantity: $quantity, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$OfflineSyncData extends GeneratedDatabase {
  _$OfflineSyncData(QueryExecutor e) : super(e);
  $OfflineSyncDataManager get managers => $OfflineSyncDataManager(this);
  late final $OfflineQuickOrderCustomersTable offlineQuickOrderCustomers =
      $OfflineQuickOrderCustomersTable(this);
  late final $OfflineQuickOrderProductsTable offlineQuickOrderProducts =
      $OfflineQuickOrderProductsTable(this);
  late final $OfflineAlterationProductsTable offlineAlterationProducts =
      $OfflineAlterationProductsTable(this);
  late final $OfflineProductMeasurementsTable offlineProductMeasurements =
      $OfflineProductMeasurementsTable(this);
  late final $OfflineSpecialInstructionsTable offlineSpecialInstructions =
      $OfflineSpecialInstructionsTable(this);
  late final $ReadyMadeProductsTable readyMadeProducts =
      $ReadyMadeProductsTable(this);
  late final $ReadyMadeAccessoriesTable readyMadeAccessories =
      $ReadyMadeAccessoriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        offlineQuickOrderCustomers,
        offlineQuickOrderProducts,
        offlineAlterationProducts,
        offlineProductMeasurements,
        offlineSpecialInstructions,
        readyMadeProducts,
        readyMadeAccessories
      ];
}

typedef $$OfflineQuickOrderCustomersTableCreateCompanionBuilder
    = OfflineQuickOrderCustomersCompanion Function({
  Value<String> id,
  Value<String> dataType,
  Value<String?> country,
  Value<String?> phoneNumber,
  Value<String?> email,
  Value<String?> alternatePhoneNumber,
  Value<String?> customerName,
  Value<String?> gender,
  Value<String?> dateOfBirth,
  Value<String?> address,
  Value<String?> customerFront,
  Value<String?> customerBack,
  Value<String?> customerSide,
  Value<bool> isSynced,
  Value<int> rowid,
});
typedef $$OfflineQuickOrderCustomersTableUpdateCompanionBuilder
    = OfflineQuickOrderCustomersCompanion Function({
  Value<String> id,
  Value<String> dataType,
  Value<String?> country,
  Value<String?> phoneNumber,
  Value<String?> email,
  Value<String?> alternatePhoneNumber,
  Value<String?> customerName,
  Value<String?> gender,
  Value<String?> dateOfBirth,
  Value<String?> address,
  Value<String?> customerFront,
  Value<String?> customerBack,
  Value<String?> customerSide,
  Value<bool> isSynced,
  Value<int> rowid,
});

class $$OfflineQuickOrderCustomersTableFilterComposer
    extends Composer<_$OfflineSyncData, $OfflineQuickOrderCustomersTable> {
  $$OfflineQuickOrderCustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alternatePhoneNumber => $composableBuilder(
      column: $table.alternatePhoneNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerName => $composableBuilder(
      column: $table.customerName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateOfBirth => $composableBuilder(
      column: $table.dateOfBirth, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerFront => $composableBuilder(
      column: $table.customerFront, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerBack => $composableBuilder(
      column: $table.customerBack, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerSide => $composableBuilder(
      column: $table.customerSide, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));
}

class $$OfflineQuickOrderCustomersTableOrderingComposer
    extends Composer<_$OfflineSyncData, $OfflineQuickOrderCustomersTable> {
  $$OfflineQuickOrderCustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alternatePhoneNumber => $composableBuilder(
      column: $table.alternatePhoneNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerName => $composableBuilder(
      column: $table.customerName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
      column: $table.dateOfBirth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerFront => $composableBuilder(
      column: $table.customerFront,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerBack => $composableBuilder(
      column: $table.customerBack,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerSide => $composableBuilder(
      column: $table.customerSide,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));
}

class $$OfflineQuickOrderCustomersTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $OfflineQuickOrderCustomersTable> {
  $$OfflineQuickOrderCustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
      column: $table.phoneNumber, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get alternatePhoneNumber => $composableBuilder(
      column: $table.alternatePhoneNumber, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
      column: $table.customerName, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get dateOfBirth => $composableBuilder(
      column: $table.dateOfBirth, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get customerFront => $composableBuilder(
      column: $table.customerFront, builder: (column) => column);

  GeneratedColumn<String> get customerBack => $composableBuilder(
      column: $table.customerBack, builder: (column) => column);

  GeneratedColumn<String> get customerSide => $composableBuilder(
      column: $table.customerSide, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$OfflineQuickOrderCustomersTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $OfflineQuickOrderCustomersTable,
    OfflineQuickOrderCustomer,
    $$OfflineQuickOrderCustomersTableFilterComposer,
    $$OfflineQuickOrderCustomersTableOrderingComposer,
    $$OfflineQuickOrderCustomersTableAnnotationComposer,
    $$OfflineQuickOrderCustomersTableCreateCompanionBuilder,
    $$OfflineQuickOrderCustomersTableUpdateCompanionBuilder,
    (
      OfflineQuickOrderCustomer,
      BaseReferences<_$OfflineSyncData, $OfflineQuickOrderCustomersTable,
          OfflineQuickOrderCustomer>
    ),
    OfflineQuickOrderCustomer,
    PrefetchHooks Function()> {
  $$OfflineQuickOrderCustomersTableTableManager(
      _$OfflineSyncData db, $OfflineQuickOrderCustomersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineQuickOrderCustomersTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineQuickOrderCustomersTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineQuickOrderCustomersTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String?> country = const Value.absent(),
            Value<String?> phoneNumber = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> alternatePhoneNumber = const Value.absent(),
            Value<String?> customerName = const Value.absent(),
            Value<String?> gender = const Value.absent(),
            Value<String?> dateOfBirth = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> customerFront = const Value.absent(),
            Value<String?> customerBack = const Value.absent(),
            Value<String?> customerSide = const Value.absent(),
            Value<bool> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OfflineQuickOrderCustomersCompanion(
            id: id,
            dataType: dataType,
            country: country,
            phoneNumber: phoneNumber,
            email: email,
            alternatePhoneNumber: alternatePhoneNumber,
            customerName: customerName,
            gender: gender,
            dateOfBirth: dateOfBirth,
            address: address,
            customerFront: customerFront,
            customerBack: customerBack,
            customerSide: customerSide,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String?> country = const Value.absent(),
            Value<String?> phoneNumber = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> alternatePhoneNumber = const Value.absent(),
            Value<String?> customerName = const Value.absent(),
            Value<String?> gender = const Value.absent(),
            Value<String?> dateOfBirth = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> customerFront = const Value.absent(),
            Value<String?> customerBack = const Value.absent(),
            Value<String?> customerSide = const Value.absent(),
            Value<bool> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OfflineQuickOrderCustomersCompanion.insert(
            id: id,
            dataType: dataType,
            country: country,
            phoneNumber: phoneNumber,
            email: email,
            alternatePhoneNumber: alternatePhoneNumber,
            customerName: customerName,
            gender: gender,
            dateOfBirth: dateOfBirth,
            address: address,
            customerFront: customerFront,
            customerBack: customerBack,
            customerSide: customerSide,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OfflineQuickOrderCustomersTableProcessedTableManager
    = ProcessedTableManager<
        _$OfflineSyncData,
        $OfflineQuickOrderCustomersTable,
        OfflineQuickOrderCustomer,
        $$OfflineQuickOrderCustomersTableFilterComposer,
        $$OfflineQuickOrderCustomersTableOrderingComposer,
        $$OfflineQuickOrderCustomersTableAnnotationComposer,
        $$OfflineQuickOrderCustomersTableCreateCompanionBuilder,
        $$OfflineQuickOrderCustomersTableUpdateCompanionBuilder,
        (
          OfflineQuickOrderCustomer,
          BaseReferences<_$OfflineSyncData, $OfflineQuickOrderCustomersTable,
              OfflineQuickOrderCustomer>
        ),
        OfflineQuickOrderCustomer,
        PrefetchHooks Function()>;
typedef $$OfflineQuickOrderProductsTableCreateCompanionBuilder
    = OfflineQuickOrderProductsCompanion Function({
  Value<int> localId,
  required String customerId,
  Value<String> dataType,
  Value<String?> jsonBody,
});
typedef $$OfflineQuickOrderProductsTableUpdateCompanionBuilder
    = OfflineQuickOrderProductsCompanion Function({
  Value<int> localId,
  Value<String> customerId,
  Value<String> dataType,
  Value<String?> jsonBody,
});

class $$OfflineQuickOrderProductsTableFilterComposer
    extends Composer<_$OfflineSyncData, $OfflineQuickOrderProductsTable> {
  $$OfflineQuickOrderProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get jsonBody => $composableBuilder(
      column: $table.jsonBody, builder: (column) => ColumnFilters(column));
}

class $$OfflineQuickOrderProductsTableOrderingComposer
    extends Composer<_$OfflineSyncData, $OfflineQuickOrderProductsTable> {
  $$OfflineQuickOrderProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get jsonBody => $composableBuilder(
      column: $table.jsonBody, builder: (column) => ColumnOrderings(column));
}

class $$OfflineQuickOrderProductsTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $OfflineQuickOrderProductsTable> {
  $$OfflineQuickOrderProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get jsonBody =>
      $composableBuilder(column: $table.jsonBody, builder: (column) => column);
}

class $$OfflineQuickOrderProductsTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $OfflineQuickOrderProductsTable,
    OfflineQuickOrderProduct,
    $$OfflineQuickOrderProductsTableFilterComposer,
    $$OfflineQuickOrderProductsTableOrderingComposer,
    $$OfflineQuickOrderProductsTableAnnotationComposer,
    $$OfflineQuickOrderProductsTableCreateCompanionBuilder,
    $$OfflineQuickOrderProductsTableUpdateCompanionBuilder,
    (
      OfflineQuickOrderProduct,
      BaseReferences<_$OfflineSyncData, $OfflineQuickOrderProductsTable,
          OfflineQuickOrderProduct>
    ),
    OfflineQuickOrderProduct,
    PrefetchHooks Function()> {
  $$OfflineQuickOrderProductsTableTableManager(
      _$OfflineSyncData db, $OfflineQuickOrderProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineQuickOrderProductsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineQuickOrderProductsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineQuickOrderProductsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> customerId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String?> jsonBody = const Value.absent(),
          }) =>
              OfflineQuickOrderProductsCompanion(
            localId: localId,
            customerId: customerId,
            dataType: dataType,
            jsonBody: jsonBody,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            required String customerId,
            Value<String> dataType = const Value.absent(),
            Value<String?> jsonBody = const Value.absent(),
          }) =>
              OfflineQuickOrderProductsCompanion.insert(
            localId: localId,
            customerId: customerId,
            dataType: dataType,
            jsonBody: jsonBody,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OfflineQuickOrderProductsTableProcessedTableManager
    = ProcessedTableManager<
        _$OfflineSyncData,
        $OfflineQuickOrderProductsTable,
        OfflineQuickOrderProduct,
        $$OfflineQuickOrderProductsTableFilterComposer,
        $$OfflineQuickOrderProductsTableOrderingComposer,
        $$OfflineQuickOrderProductsTableAnnotationComposer,
        $$OfflineQuickOrderProductsTableCreateCompanionBuilder,
        $$OfflineQuickOrderProductsTableUpdateCompanionBuilder,
        (
          OfflineQuickOrderProduct,
          BaseReferences<_$OfflineSyncData, $OfflineQuickOrderProductsTable,
              OfflineQuickOrderProduct>
        ),
        OfflineQuickOrderProduct,
        PrefetchHooks Function()>;
typedef $$OfflineAlterationProductsTableCreateCompanionBuilder
    = OfflineAlterationProductsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  required String customerId,
  required String productName,
  Value<String?> frontImage,
  Value<String?> backImage,
  Value<String?> jsonBody,
});
typedef $$OfflineAlterationProductsTableUpdateCompanionBuilder
    = OfflineAlterationProductsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  Value<String> customerId,
  Value<String> productName,
  Value<String?> frontImage,
  Value<String?> backImage,
  Value<String?> jsonBody,
});

class $$OfflineAlterationProductsTableFilterComposer
    extends Composer<_$OfflineSyncData, $OfflineAlterationProductsTable> {
  $$OfflineAlterationProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get frontImage => $composableBuilder(
      column: $table.frontImage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get backImage => $composableBuilder(
      column: $table.backImage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get jsonBody => $composableBuilder(
      column: $table.jsonBody, builder: (column) => ColumnFilters(column));
}

class $$OfflineAlterationProductsTableOrderingComposer
    extends Composer<_$OfflineSyncData, $OfflineAlterationProductsTable> {
  $$OfflineAlterationProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frontImage => $composableBuilder(
      column: $table.frontImage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get backImage => $composableBuilder(
      column: $table.backImage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get jsonBody => $composableBuilder(
      column: $table.jsonBody, builder: (column) => ColumnOrderings(column));
}

class $$OfflineAlterationProductsTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $OfflineAlterationProductsTable> {
  $$OfflineAlterationProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => column);

  GeneratedColumn<String> get frontImage => $composableBuilder(
      column: $table.frontImage, builder: (column) => column);

  GeneratedColumn<String> get backImage =>
      $composableBuilder(column: $table.backImage, builder: (column) => column);

  GeneratedColumn<String> get jsonBody =>
      $composableBuilder(column: $table.jsonBody, builder: (column) => column);
}

class $$OfflineAlterationProductsTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $OfflineAlterationProductsTable,
    OfflineAlterationProduct,
    $$OfflineAlterationProductsTableFilterComposer,
    $$OfflineAlterationProductsTableOrderingComposer,
    $$OfflineAlterationProductsTableAnnotationComposer,
    $$OfflineAlterationProductsTableCreateCompanionBuilder,
    $$OfflineAlterationProductsTableUpdateCompanionBuilder,
    (
      OfflineAlterationProduct,
      BaseReferences<_$OfflineSyncData, $OfflineAlterationProductsTable,
          OfflineAlterationProduct>
    ),
    OfflineAlterationProduct,
    PrefetchHooks Function()> {
  $$OfflineAlterationProductsTableTableManager(
      _$OfflineSyncData db, $OfflineAlterationProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineAlterationProductsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineAlterationProductsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineAlterationProductsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String> customerId = const Value.absent(),
            Value<String> productName = const Value.absent(),
            Value<String?> frontImage = const Value.absent(),
            Value<String?> backImage = const Value.absent(),
            Value<String?> jsonBody = const Value.absent(),
          }) =>
              OfflineAlterationProductsCompanion(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            productName: productName,
            frontImage: frontImage,
            backImage: backImage,
            jsonBody: jsonBody,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            required String customerId,
            required String productName,
            Value<String?> frontImage = const Value.absent(),
            Value<String?> backImage = const Value.absent(),
            Value<String?> jsonBody = const Value.absent(),
          }) =>
              OfflineAlterationProductsCompanion.insert(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            productName: productName,
            frontImage: frontImage,
            backImage: backImage,
            jsonBody: jsonBody,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OfflineAlterationProductsTableProcessedTableManager
    = ProcessedTableManager<
        _$OfflineSyncData,
        $OfflineAlterationProductsTable,
        OfflineAlterationProduct,
        $$OfflineAlterationProductsTableFilterComposer,
        $$OfflineAlterationProductsTableOrderingComposer,
        $$OfflineAlterationProductsTableAnnotationComposer,
        $$OfflineAlterationProductsTableCreateCompanionBuilder,
        $$OfflineAlterationProductsTableUpdateCompanionBuilder,
        (
          OfflineAlterationProduct,
          BaseReferences<_$OfflineSyncData, $OfflineAlterationProductsTable,
              OfflineAlterationProduct>
        ),
        OfflineAlterationProduct,
        PrefetchHooks Function()>;
typedef $$OfflineProductMeasurementsTableCreateCompanionBuilder
    = OfflineProductMeasurementsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  required String productId,
  Value<String?> name,
  Value<String?> measurmentVoiceRecording,
  Value<String?> measurmentSizePreference,
  Value<String?> mesurmentsJson,
  required String customerId,
});
typedef $$OfflineProductMeasurementsTableUpdateCompanionBuilder
    = OfflineProductMeasurementsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  Value<String> productId,
  Value<String?> name,
  Value<String?> measurmentVoiceRecording,
  Value<String?> measurmentSizePreference,
  Value<String?> mesurmentsJson,
  Value<String> customerId,
});

class $$OfflineProductMeasurementsTableFilterComposer
    extends Composer<_$OfflineSyncData, $OfflineProductMeasurementsTable> {
  $$OfflineProductMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productId => $composableBuilder(
      column: $table.productId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get measurmentVoiceRecording => $composableBuilder(
      column: $table.measurmentVoiceRecording,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get measurmentSizePreference => $composableBuilder(
      column: $table.measurmentSizePreference,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mesurmentsJson => $composableBuilder(
      column: $table.mesurmentsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));
}

class $$OfflineProductMeasurementsTableOrderingComposer
    extends Composer<_$OfflineSyncData, $OfflineProductMeasurementsTable> {
  $$OfflineProductMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productId => $composableBuilder(
      column: $table.productId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get measurmentVoiceRecording => $composableBuilder(
      column: $table.measurmentVoiceRecording,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get measurmentSizePreference => $composableBuilder(
      column: $table.measurmentSizePreference,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mesurmentsJson => $composableBuilder(
      column: $table.mesurmentsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));
}

class $$OfflineProductMeasurementsTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $OfflineProductMeasurementsTable> {
  $$OfflineProductMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get measurmentVoiceRecording => $composableBuilder(
      column: $table.measurmentVoiceRecording, builder: (column) => column);

  GeneratedColumn<String> get measurmentSizePreference => $composableBuilder(
      column: $table.measurmentSizePreference, builder: (column) => column);

  GeneratedColumn<String> get mesurmentsJson => $composableBuilder(
      column: $table.mesurmentsJson, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);
}

class $$OfflineProductMeasurementsTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $OfflineProductMeasurementsTable,
    OfflineProductMeasurement,
    $$OfflineProductMeasurementsTableFilterComposer,
    $$OfflineProductMeasurementsTableOrderingComposer,
    $$OfflineProductMeasurementsTableAnnotationComposer,
    $$OfflineProductMeasurementsTableCreateCompanionBuilder,
    $$OfflineProductMeasurementsTableUpdateCompanionBuilder,
    (
      OfflineProductMeasurement,
      BaseReferences<_$OfflineSyncData, $OfflineProductMeasurementsTable,
          OfflineProductMeasurement>
    ),
    OfflineProductMeasurement,
    PrefetchHooks Function()> {
  $$OfflineProductMeasurementsTableTableManager(
      _$OfflineSyncData db, $OfflineProductMeasurementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineProductMeasurementsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineProductMeasurementsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineProductMeasurementsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String> productId = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> measurmentVoiceRecording = const Value.absent(),
            Value<String?> measurmentSizePreference = const Value.absent(),
            Value<String?> mesurmentsJson = const Value.absent(),
            Value<String> customerId = const Value.absent(),
          }) =>
              OfflineProductMeasurementsCompanion(
            localId: localId,
            dataType: dataType,
            productId: productId,
            name: name,
            measurmentVoiceRecording: measurmentVoiceRecording,
            measurmentSizePreference: measurmentSizePreference,
            mesurmentsJson: mesurmentsJson,
            customerId: customerId,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            required String productId,
            Value<String?> name = const Value.absent(),
            Value<String?> measurmentVoiceRecording = const Value.absent(),
            Value<String?> measurmentSizePreference = const Value.absent(),
            Value<String?> mesurmentsJson = const Value.absent(),
            required String customerId,
          }) =>
              OfflineProductMeasurementsCompanion.insert(
            localId: localId,
            dataType: dataType,
            productId: productId,
            name: name,
            measurmentVoiceRecording: measurmentVoiceRecording,
            measurmentSizePreference: measurmentSizePreference,
            mesurmentsJson: mesurmentsJson,
            customerId: customerId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OfflineProductMeasurementsTableProcessedTableManager
    = ProcessedTableManager<
        _$OfflineSyncData,
        $OfflineProductMeasurementsTable,
        OfflineProductMeasurement,
        $$OfflineProductMeasurementsTableFilterComposer,
        $$OfflineProductMeasurementsTableOrderingComposer,
        $$OfflineProductMeasurementsTableAnnotationComposer,
        $$OfflineProductMeasurementsTableCreateCompanionBuilder,
        $$OfflineProductMeasurementsTableUpdateCompanionBuilder,
        (
          OfflineProductMeasurement,
          BaseReferences<_$OfflineSyncData, $OfflineProductMeasurementsTable,
              OfflineProductMeasurement>
        ),
        OfflineProductMeasurement,
        PrefetchHooks Function()>;
typedef $$OfflineSpecialInstructionsTableCreateCompanionBuilder
    = OfflineSpecialInstructionsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  Value<String?> customerId,
  Value<String?> productId,
  Value<String?> name,
  Value<String?> instructionPhotos,
  Value<String?> instructionNotes,
  Value<String?> instructionHandNotes,
  Value<String?> instructionVoice,
});
typedef $$OfflineSpecialInstructionsTableUpdateCompanionBuilder
    = OfflineSpecialInstructionsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  Value<String?> customerId,
  Value<String?> productId,
  Value<String?> name,
  Value<String?> instructionPhotos,
  Value<String?> instructionNotes,
  Value<String?> instructionHandNotes,
  Value<String?> instructionVoice,
});

class $$OfflineSpecialInstructionsTableFilterComposer
    extends Composer<_$OfflineSyncData, $OfflineSpecialInstructionsTable> {
  $$OfflineSpecialInstructionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productId => $composableBuilder(
      column: $table.productId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructionPhotos => $composableBuilder(
      column: $table.instructionPhotos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructionNotes => $composableBuilder(
      column: $table.instructionNotes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructionHandNotes => $composableBuilder(
      column: $table.instructionHandNotes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructionVoice => $composableBuilder(
      column: $table.instructionVoice,
      builder: (column) => ColumnFilters(column));
}

class $$OfflineSpecialInstructionsTableOrderingComposer
    extends Composer<_$OfflineSyncData, $OfflineSpecialInstructionsTable> {
  $$OfflineSpecialInstructionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productId => $composableBuilder(
      column: $table.productId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructionPhotos => $composableBuilder(
      column: $table.instructionPhotos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructionNotes => $composableBuilder(
      column: $table.instructionNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructionHandNotes => $composableBuilder(
      column: $table.instructionHandNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructionVoice => $composableBuilder(
      column: $table.instructionVoice,
      builder: (column) => ColumnOrderings(column));
}

class $$OfflineSpecialInstructionsTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $OfflineSpecialInstructionsTable> {
  $$OfflineSpecialInstructionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get instructionPhotos => $composableBuilder(
      column: $table.instructionPhotos, builder: (column) => column);

  GeneratedColumn<String> get instructionNotes => $composableBuilder(
      column: $table.instructionNotes, builder: (column) => column);

  GeneratedColumn<String> get instructionHandNotes => $composableBuilder(
      column: $table.instructionHandNotes, builder: (column) => column);

  GeneratedColumn<String> get instructionVoice => $composableBuilder(
      column: $table.instructionVoice, builder: (column) => column);
}

class $$OfflineSpecialInstructionsTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $OfflineSpecialInstructionsTable,
    OfflineSpecialInstruction,
    $$OfflineSpecialInstructionsTableFilterComposer,
    $$OfflineSpecialInstructionsTableOrderingComposer,
    $$OfflineSpecialInstructionsTableAnnotationComposer,
    $$OfflineSpecialInstructionsTableCreateCompanionBuilder,
    $$OfflineSpecialInstructionsTableUpdateCompanionBuilder,
    (
      OfflineSpecialInstruction,
      BaseReferences<_$OfflineSyncData, $OfflineSpecialInstructionsTable,
          OfflineSpecialInstruction>
    ),
    OfflineSpecialInstruction,
    PrefetchHooks Function()> {
  $$OfflineSpecialInstructionsTableTableManager(
      _$OfflineSyncData db, $OfflineSpecialInstructionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineSpecialInstructionsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineSpecialInstructionsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineSpecialInstructionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String?> customerId = const Value.absent(),
            Value<String?> productId = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> instructionPhotos = const Value.absent(),
            Value<String?> instructionNotes = const Value.absent(),
            Value<String?> instructionHandNotes = const Value.absent(),
            Value<String?> instructionVoice = const Value.absent(),
          }) =>
              OfflineSpecialInstructionsCompanion(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            productId: productId,
            name: name,
            instructionPhotos: instructionPhotos,
            instructionNotes: instructionNotes,
            instructionHandNotes: instructionHandNotes,
            instructionVoice: instructionVoice,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String?> customerId = const Value.absent(),
            Value<String?> productId = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> instructionPhotos = const Value.absent(),
            Value<String?> instructionNotes = const Value.absent(),
            Value<String?> instructionHandNotes = const Value.absent(),
            Value<String?> instructionVoice = const Value.absent(),
          }) =>
              OfflineSpecialInstructionsCompanion.insert(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            productId: productId,
            name: name,
            instructionPhotos: instructionPhotos,
            instructionNotes: instructionNotes,
            instructionHandNotes: instructionHandNotes,
            instructionVoice: instructionVoice,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OfflineSpecialInstructionsTableProcessedTableManager
    = ProcessedTableManager<
        _$OfflineSyncData,
        $OfflineSpecialInstructionsTable,
        OfflineSpecialInstruction,
        $$OfflineSpecialInstructionsTableFilterComposer,
        $$OfflineSpecialInstructionsTableOrderingComposer,
        $$OfflineSpecialInstructionsTableAnnotationComposer,
        $$OfflineSpecialInstructionsTableCreateCompanionBuilder,
        $$OfflineSpecialInstructionsTableUpdateCompanionBuilder,
        (
          OfflineSpecialInstruction,
          BaseReferences<_$OfflineSyncData, $OfflineSpecialInstructionsTable,
              OfflineSpecialInstruction>
        ),
        OfflineSpecialInstruction,
        PrefetchHooks Function()>;
typedef $$ReadyMadeProductsTableCreateCompanionBuilder
    = ReadyMadeProductsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  required String customerId,
  required String gender,
  required String productName,
  Value<String?> readymadeProductImage,
  Value<String?> productNumber,
  Value<double?> productPrice,
  Value<String?> sizeJson,
  Value<DateTime> createdAt,
});
typedef $$ReadyMadeProductsTableUpdateCompanionBuilder
    = ReadyMadeProductsCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  Value<String> customerId,
  Value<String> gender,
  Value<String> productName,
  Value<String?> readymadeProductImage,
  Value<String?> productNumber,
  Value<double?> productPrice,
  Value<String?> sizeJson,
  Value<DateTime> createdAt,
});

class $$ReadyMadeProductsTableFilterComposer
    extends Composer<_$OfflineSyncData, $ReadyMadeProductsTable> {
  $$ReadyMadeProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get readymadeProductImage => $composableBuilder(
      column: $table.readymadeProductImage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productNumber => $composableBuilder(
      column: $table.productNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get productPrice => $composableBuilder(
      column: $table.productPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sizeJson => $composableBuilder(
      column: $table.sizeJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$ReadyMadeProductsTableOrderingComposer
    extends Composer<_$OfflineSyncData, $ReadyMadeProductsTable> {
  $$ReadyMadeProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get readymadeProductImage => $composableBuilder(
      column: $table.readymadeProductImage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productNumber => $composableBuilder(
      column: $table.productNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get productPrice => $composableBuilder(
      column: $table.productPrice,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sizeJson => $composableBuilder(
      column: $table.sizeJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ReadyMadeProductsTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $ReadyMadeProductsTable> {
  $$ReadyMadeProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => column);

  GeneratedColumn<String> get readymadeProductImage => $composableBuilder(
      column: $table.readymadeProductImage, builder: (column) => column);

  GeneratedColumn<String> get productNumber => $composableBuilder(
      column: $table.productNumber, builder: (column) => column);

  GeneratedColumn<double> get productPrice => $composableBuilder(
      column: $table.productPrice, builder: (column) => column);

  GeneratedColumn<String> get sizeJson =>
      $composableBuilder(column: $table.sizeJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReadyMadeProductsTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $ReadyMadeProductsTable,
    ReadyMadeProduct,
    $$ReadyMadeProductsTableFilterComposer,
    $$ReadyMadeProductsTableOrderingComposer,
    $$ReadyMadeProductsTableAnnotationComposer,
    $$ReadyMadeProductsTableCreateCompanionBuilder,
    $$ReadyMadeProductsTableUpdateCompanionBuilder,
    (
      ReadyMadeProduct,
      BaseReferences<_$OfflineSyncData, $ReadyMadeProductsTable,
          ReadyMadeProduct>
    ),
    ReadyMadeProduct,
    PrefetchHooks Function()> {
  $$ReadyMadeProductsTableTableManager(
      _$OfflineSyncData db, $ReadyMadeProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadyMadeProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadyMadeProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadyMadeProductsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String> customerId = const Value.absent(),
            Value<String> gender = const Value.absent(),
            Value<String> productName = const Value.absent(),
            Value<String?> readymadeProductImage = const Value.absent(),
            Value<String?> productNumber = const Value.absent(),
            Value<double?> productPrice = const Value.absent(),
            Value<String?> sizeJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ReadyMadeProductsCompanion(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            gender: gender,
            productName: productName,
            readymadeProductImage: readymadeProductImage,
            productNumber: productNumber,
            productPrice: productPrice,
            sizeJson: sizeJson,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            required String customerId,
            required String gender,
            required String productName,
            Value<String?> readymadeProductImage = const Value.absent(),
            Value<String?> productNumber = const Value.absent(),
            Value<double?> productPrice = const Value.absent(),
            Value<String?> sizeJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ReadyMadeProductsCompanion.insert(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            gender: gender,
            productName: productName,
            readymadeProductImage: readymadeProductImage,
            productNumber: productNumber,
            productPrice: productPrice,
            sizeJson: sizeJson,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ReadyMadeProductsTableProcessedTableManager = ProcessedTableManager<
    _$OfflineSyncData,
    $ReadyMadeProductsTable,
    ReadyMadeProduct,
    $$ReadyMadeProductsTableFilterComposer,
    $$ReadyMadeProductsTableOrderingComposer,
    $$ReadyMadeProductsTableAnnotationComposer,
    $$ReadyMadeProductsTableCreateCompanionBuilder,
    $$ReadyMadeProductsTableUpdateCompanionBuilder,
    (
      ReadyMadeProduct,
      BaseReferences<_$OfflineSyncData, $ReadyMadeProductsTable,
          ReadyMadeProduct>
    ),
    ReadyMadeProduct,
    PrefetchHooks Function()>;
typedef $$ReadyMadeAccessoriesTableCreateCompanionBuilder
    = ReadyMadeAccessoriesCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  required String customerId,
  Value<String?> gender,
  Value<String?> accessoriesName,
  Value<String?> readymadeAccessoriesImage,
  Value<String?> accessoriesNumber,
  Value<double?> accessoriesPrice,
  Value<int?> quantity,
  Value<DateTime> createdAt,
});
typedef $$ReadyMadeAccessoriesTableUpdateCompanionBuilder
    = ReadyMadeAccessoriesCompanion Function({
  Value<int> localId,
  Value<String> dataType,
  Value<String> customerId,
  Value<String?> gender,
  Value<String?> accessoriesName,
  Value<String?> readymadeAccessoriesImage,
  Value<String?> accessoriesNumber,
  Value<double?> accessoriesPrice,
  Value<int?> quantity,
  Value<DateTime> createdAt,
});

class $$ReadyMadeAccessoriesTableFilterComposer
    extends Composer<_$OfflineSyncData, $ReadyMadeAccessoriesTable> {
  $$ReadyMadeAccessoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accessoriesName => $composableBuilder(
      column: $table.accessoriesName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get readymadeAccessoriesImage => $composableBuilder(
      column: $table.readymadeAccessoriesImage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accessoriesNumber => $composableBuilder(
      column: $table.accessoriesNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get accessoriesPrice => $composableBuilder(
      column: $table.accessoriesPrice,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$ReadyMadeAccessoriesTableOrderingComposer
    extends Composer<_$OfflineSyncData, $ReadyMadeAccessoriesTable> {
  $$ReadyMadeAccessoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localId => $composableBuilder(
      column: $table.localId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataType => $composableBuilder(
      column: $table.dataType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gender => $composableBuilder(
      column: $table.gender, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accessoriesName => $composableBuilder(
      column: $table.accessoriesName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get readymadeAccessoriesImage => $composableBuilder(
      column: $table.readymadeAccessoriesImage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accessoriesNumber => $composableBuilder(
      column: $table.accessoriesNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get accessoriesPrice => $composableBuilder(
      column: $table.accessoriesPrice,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$ReadyMadeAccessoriesTableAnnotationComposer
    extends Composer<_$OfflineSyncData, $ReadyMadeAccessoriesTable> {
  $$ReadyMadeAccessoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get accessoriesName => $composableBuilder(
      column: $table.accessoriesName, builder: (column) => column);

  GeneratedColumn<String> get readymadeAccessoriesImage => $composableBuilder(
      column: $table.readymadeAccessoriesImage, builder: (column) => column);

  GeneratedColumn<String> get accessoriesNumber => $composableBuilder(
      column: $table.accessoriesNumber, builder: (column) => column);

  GeneratedColumn<double> get accessoriesPrice => $composableBuilder(
      column: $table.accessoriesPrice, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReadyMadeAccessoriesTableTableManager extends RootTableManager<
    _$OfflineSyncData,
    $ReadyMadeAccessoriesTable,
    ReadyMadeAccessory,
    $$ReadyMadeAccessoriesTableFilterComposer,
    $$ReadyMadeAccessoriesTableOrderingComposer,
    $$ReadyMadeAccessoriesTableAnnotationComposer,
    $$ReadyMadeAccessoriesTableCreateCompanionBuilder,
    $$ReadyMadeAccessoriesTableUpdateCompanionBuilder,
    (
      ReadyMadeAccessory,
      BaseReferences<_$OfflineSyncData, $ReadyMadeAccessoriesTable,
          ReadyMadeAccessory>
    ),
    ReadyMadeAccessory,
    PrefetchHooks Function()> {
  $$ReadyMadeAccessoriesTableTableManager(
      _$OfflineSyncData db, $ReadyMadeAccessoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadyMadeAccessoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReadyMadeAccessoriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReadyMadeAccessoriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            Value<String> customerId = const Value.absent(),
            Value<String?> gender = const Value.absent(),
            Value<String?> accessoriesName = const Value.absent(),
            Value<String?> readymadeAccessoriesImage = const Value.absent(),
            Value<String?> accessoriesNumber = const Value.absent(),
            Value<double?> accessoriesPrice = const Value.absent(),
            Value<int?> quantity = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ReadyMadeAccessoriesCompanion(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            gender: gender,
            accessoriesName: accessoriesName,
            readymadeAccessoriesImage: readymadeAccessoriesImage,
            accessoriesNumber: accessoriesNumber,
            accessoriesPrice: accessoriesPrice,
            quantity: quantity,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> localId = const Value.absent(),
            Value<String> dataType = const Value.absent(),
            required String customerId,
            Value<String?> gender = const Value.absent(),
            Value<String?> accessoriesName = const Value.absent(),
            Value<String?> readymadeAccessoriesImage = const Value.absent(),
            Value<String?> accessoriesNumber = const Value.absent(),
            Value<double?> accessoriesPrice = const Value.absent(),
            Value<int?> quantity = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              ReadyMadeAccessoriesCompanion.insert(
            localId: localId,
            dataType: dataType,
            customerId: customerId,
            gender: gender,
            accessoriesName: accessoriesName,
            readymadeAccessoriesImage: readymadeAccessoriesImage,
            accessoriesNumber: accessoriesNumber,
            accessoriesPrice: accessoriesPrice,
            quantity: quantity,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ReadyMadeAccessoriesTableProcessedTableManager
    = ProcessedTableManager<
        _$OfflineSyncData,
        $ReadyMadeAccessoriesTable,
        ReadyMadeAccessory,
        $$ReadyMadeAccessoriesTableFilterComposer,
        $$ReadyMadeAccessoriesTableOrderingComposer,
        $$ReadyMadeAccessoriesTableAnnotationComposer,
        $$ReadyMadeAccessoriesTableCreateCompanionBuilder,
        $$ReadyMadeAccessoriesTableUpdateCompanionBuilder,
        (
          ReadyMadeAccessory,
          BaseReferences<_$OfflineSyncData, $ReadyMadeAccessoriesTable,
              ReadyMadeAccessory>
        ),
        ReadyMadeAccessory,
        PrefetchHooks Function()>;

class $OfflineSyncDataManager {
  final _$OfflineSyncData _db;
  $OfflineSyncDataManager(this._db);
  $$OfflineQuickOrderCustomersTableTableManager
      get offlineQuickOrderCustomers =>
          $$OfflineQuickOrderCustomersTableTableManager(
              _db, _db.offlineQuickOrderCustomers);
  $$OfflineQuickOrderProductsTableTableManager get offlineQuickOrderProducts =>
      $$OfflineQuickOrderProductsTableTableManager(
          _db, _db.offlineQuickOrderProducts);
  $$OfflineAlterationProductsTableTableManager get offlineAlterationProducts =>
      $$OfflineAlterationProductsTableTableManager(
          _db, _db.offlineAlterationProducts);
  $$OfflineProductMeasurementsTableTableManager
      get offlineProductMeasurements =>
          $$OfflineProductMeasurementsTableTableManager(
              _db, _db.offlineProductMeasurements);
  $$OfflineSpecialInstructionsTableTableManager
      get offlineSpecialInstructions =>
          $$OfflineSpecialInstructionsTableTableManager(
              _db, _db.offlineSpecialInstructions);
  $$ReadyMadeProductsTableTableManager get readyMadeProducts =>
      $$ReadyMadeProductsTableTableManager(_db, _db.readyMadeProducts);
  $$ReadyMadeAccessoriesTableTableManager get readyMadeAccessories =>
      $$ReadyMadeAccessoriesTableTableManager(_db, _db.readyMadeAccessories);
}
