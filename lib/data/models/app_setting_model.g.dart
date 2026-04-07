// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_setting_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAppSettingModelCollection on Isar {
  IsarCollection<AppSettingModel> get appSettingModels => this.collection();
}

const AppSettingModelSchema = CollectionSchema(
  name: r'AppSettingModel',
  id: 1359453260458672455,
  properties: {
    r'isDarkMode': PropertySchema(
      id: 0,
      name: r'isDarkMode',
      type: IsarType.bool,
    ),
    r'isFirstLaunch': PropertySchema(
      id: 1,
      name: r'isFirstLaunch',
      type: IsarType.bool,
    ),
    r'isNotificationEnabled': PropertySchema(
      id: 2,
      name: r'isNotificationEnabled',
      type: IsarType.bool,
    ),
    r'language': PropertySchema(
      id: 3,
      name: r'language',
      type: IsarType.string,
    ),
    r'lastLoginDateTime': PropertySchema(
      id: 4,
      name: r'lastLoginDateTime',
      type: IsarType.dateTime,
    ),
    r'lastLoginTime': PropertySchema(
      id: 5,
      name: r'lastLoginTime',
      type: IsarType.string,
    ),
    r'lastSyncTime': PropertySchema(
      id: 6,
      name: r'lastSyncTime',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _appSettingModelEstimateSize,
  serialize: _appSettingModelSerialize,
  deserialize: _appSettingModelDeserialize,
  deserializeProp: _appSettingModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _appSettingModelGetId,
  getLinks: _appSettingModelGetLinks,
  attach: _appSettingModelAttach,
  version: '3.3.2',
);

int _appSettingModelEstimateSize(
  AppSettingModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.language.length * 3;
  {
    final value = object.lastLoginTime;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _appSettingModelSerialize(
  AppSettingModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.isDarkMode);
  writer.writeBool(offsets[1], object.isFirstLaunch);
  writer.writeBool(offsets[2], object.isNotificationEnabled);
  writer.writeString(offsets[3], object.language);
  writer.writeDateTime(offsets[4], object.lastLoginDateTime);
  writer.writeString(offsets[5], object.lastLoginTime);
  writer.writeDateTime(offsets[6], object.lastSyncTime);
}

AppSettingModel _appSettingModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AppSettingModel();
  object.id = id;
  object.isDarkMode = reader.readBool(offsets[0]);
  object.isFirstLaunch = reader.readBool(offsets[1]);
  object.isNotificationEnabled = reader.readBool(offsets[2]);
  object.language = reader.readString(offsets[3]);
  object.lastLoginTime = reader.readStringOrNull(offsets[5]);
  object.lastSyncTime = reader.readDateTimeOrNull(offsets[6]);
  return object;
}

P _appSettingModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _appSettingModelGetId(AppSettingModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _appSettingModelGetLinks(AppSettingModel object) {
  return [];
}

void _appSettingModelAttach(
  IsarCollection<dynamic> col,
  Id id,
  AppSettingModel object,
) {
  object.id = id;
}

extension AppSettingModelQueryWhereSort
    on QueryBuilder<AppSettingModel, AppSettingModel, QWhere> {
  QueryBuilder<AppSettingModel, AppSettingModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AppSettingModelQueryWhere
    on QueryBuilder<AppSettingModel, AppSettingModel, QWhereClause> {
  QueryBuilder<AppSettingModel, AppSettingModel, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension AppSettingModelQueryFilter
    on QueryBuilder<AppSettingModel, AppSettingModel, QFilterCondition> {
  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  isDarkModeEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isDarkMode', value: value),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  isFirstLaunchEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isFirstLaunch', value: value),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  isNotificationEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'isNotificationEnabled',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'language',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'language',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'language',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'language',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'language',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'language',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'language',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'language',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'language', value: ''),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  languageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'language', value: ''),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginDateTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastLoginDateTime'),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginDateTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastLoginDateTime'),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginDateTimeEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastLoginDateTime', value: value),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginDateTimeGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastLoginDateTime',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginDateTimeLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastLoginDateTime',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginDateTimeBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastLoginDateTime',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastLoginTime'),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastLoginTime'),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lastLoginTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastLoginTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastLoginTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastLoginTime',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lastLoginTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lastLoginTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lastLoginTime',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lastLoginTime',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastLoginTime', value: ''),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastLoginTimeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'lastLoginTime', value: ''),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastSyncTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastSyncTime'),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastSyncTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastSyncTime'),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastSyncTimeEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastSyncTime', value: value),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastSyncTimeGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastSyncTime',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastSyncTimeLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastSyncTime',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterFilterCondition>
  lastSyncTimeBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastSyncTime',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension AppSettingModelQueryObject
    on QueryBuilder<AppSettingModel, AppSettingModel, QFilterCondition> {}

extension AppSettingModelQueryLinks
    on QueryBuilder<AppSettingModel, AppSettingModel, QFilterCondition> {}

extension AppSettingModelQuerySortBy
    on QueryBuilder<AppSettingModel, AppSettingModel, QSortBy> {
  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByIsDarkMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDarkMode', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByIsDarkModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDarkMode', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByIsFirstLaunch() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isFirstLaunch', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByIsFirstLaunchDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isFirstLaunch', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByIsNotificationEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isNotificationEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByIsNotificationEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isNotificationEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLanguage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLanguageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLastLoginDateTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginDateTime', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLastLoginDateTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginDateTime', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLastLoginTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginTime', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLastLoginTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginTime', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLastSyncTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSyncTime', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  sortByLastSyncTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSyncTime', Sort.desc);
    });
  }
}

extension AppSettingModelQuerySortThenBy
    on QueryBuilder<AppSettingModel, AppSettingModel, QSortThenBy> {
  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByIsDarkMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDarkMode', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByIsDarkModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDarkMode', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByIsFirstLaunch() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isFirstLaunch', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByIsFirstLaunchDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isFirstLaunch', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByIsNotificationEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isNotificationEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByIsNotificationEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isNotificationEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLanguage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLanguageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLastLoginDateTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginDateTime', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLastLoginDateTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginDateTime', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLastLoginTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginTime', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLastLoginTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLoginTime', Sort.desc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLastSyncTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSyncTime', Sort.asc);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QAfterSortBy>
  thenByLastSyncTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSyncTime', Sort.desc);
    });
  }
}

extension AppSettingModelQueryWhereDistinct
    on QueryBuilder<AppSettingModel, AppSettingModel, QDistinct> {
  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct>
  distinctByIsDarkMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isDarkMode');
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct>
  distinctByIsFirstLaunch() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isFirstLaunch');
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct>
  distinctByIsNotificationEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isNotificationEnabled');
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct> distinctByLanguage({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'language', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct>
  distinctByLastLoginDateTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastLoginDateTime');
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct>
  distinctByLastLoginTime({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'lastLoginTime',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<AppSettingModel, AppSettingModel, QDistinct>
  distinctByLastSyncTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastSyncTime');
    });
  }
}

extension AppSettingModelQueryProperty
    on QueryBuilder<AppSettingModel, AppSettingModel, QQueryProperty> {
  QueryBuilder<AppSettingModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AppSettingModel, bool, QQueryOperations> isDarkModeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isDarkMode');
    });
  }

  QueryBuilder<AppSettingModel, bool, QQueryOperations>
  isFirstLaunchProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isFirstLaunch');
    });
  }

  QueryBuilder<AppSettingModel, bool, QQueryOperations>
  isNotificationEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isNotificationEnabled');
    });
  }

  QueryBuilder<AppSettingModel, String, QQueryOperations> languageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'language');
    });
  }

  QueryBuilder<AppSettingModel, DateTime?, QQueryOperations>
  lastLoginDateTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastLoginDateTime');
    });
  }

  QueryBuilder<AppSettingModel, String?, QQueryOperations>
  lastLoginTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastLoginTime');
    });
  }

  QueryBuilder<AppSettingModel, DateTime?, QQueryOperations>
  lastSyncTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastSyncTime');
    });
  }
}
