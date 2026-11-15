// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetSystemRecordCollection on Isar {
  IsarCollection<SystemRecord> get systemRecords => this.collection();
}

const SystemRecordSchema = CollectionSchema(
  name: r'SystemRecord',
  id: 2351883213610608703,
  properties: {
    r'activeDay': PropertySchema(
      id: 0,
      name: r'activeDay',
      type: IsarType.string,
    ),
    r'animationsEnabled': PropertySchema(
      id: 1,
      name: r'animationsEnabled',
      type: IsarType.bool,
    ),
    r'hapticsEnabled': PropertySchema(
      id: 2,
      name: r'hapticsEnabled',
      type: IsarType.bool,
    ),
    r'onboardingComplete': PropertySchema(
      id: 3,
      name: r'onboardingComplete',
      type: IsarType.bool,
    ),
    r'penaltyEndsAt': PropertySchema(
      id: 4,
      name: r'penaltyEndsAt',
      type: IsarType.dateTime,
    ),
    r'penaltyStats': PropertySchema(
      id: 5,
      name: r'penaltyStats',
      type: IsarType.stringList,
    ),
    r'schemaVersion': PropertySchema(
      id: 6,
      name: r'schemaVersion',
      type: IsarType.long,
    ),
    r'tutorialPending': PropertySchema(
      id: 7,
      name: r'tutorialPending',
      type: IsarType.bool,
    ),
  },
  estimateSize: _systemRecordEstimateSize,
  serialize: _systemRecordSerialize,
  deserialize: _systemRecordDeserialize,
  deserializeProp: _systemRecordDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _systemRecordGetId,
  getLinks: _systemRecordGetLinks,
  attach: _systemRecordAttach,
  version: '3.1.0+1',
);

int _systemRecordEstimateSize(
  SystemRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.activeDay;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.penaltyStats.length * 3;
  {
    for (var i = 0; i < object.penaltyStats.length; i++) {
      final value = object.penaltyStats[i];
      bytesCount += value.length * 3;
    }
  }
  return bytesCount;
}

void _systemRecordSerialize(
  SystemRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.activeDay);
  writer.writeBool(offsets[1], object.animationsEnabled);
  writer.writeBool(offsets[2], object.hapticsEnabled);
  writer.writeBool(offsets[3], object.onboardingComplete);
  writer.writeDateTime(offsets[4], object.penaltyEndsAt);
  writer.writeStringList(offsets[5], object.penaltyStats);
  writer.writeLong(offsets[6], object.schemaVersion);
  writer.writeBool(offsets[7], object.tutorialPending);
}

SystemRecord _systemRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SystemRecord();
  object.activeDay = reader.readStringOrNull(offsets[0]);
  object.animationsEnabled = reader.readBool(offsets[1]);
  object.hapticsEnabled = reader.readBool(offsets[2]);
  object.id = id;
  object.onboardingComplete = reader.readBool(offsets[3]);
  object.penaltyEndsAt = reader.readDateTimeOrNull(offsets[4]);
  object.penaltyStats = reader.readStringList(offsets[5]) ?? [];
  object.schemaVersion = reader.readLong(offsets[6]);
  object.tutorialPending = reader.readBool(offsets[7]);
  return object;
}

P _systemRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readStringList(offset) ?? []) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _systemRecordGetId(SystemRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _systemRecordGetLinks(SystemRecord object) {
  return [];
}

void _systemRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  SystemRecord object,
) {
  object.id = id;
}

extension SystemRecordQueryWhereSort
    on QueryBuilder<SystemRecord, SystemRecord, QWhere> {
  QueryBuilder<SystemRecord, SystemRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SystemRecordQueryWhere
    on QueryBuilder<SystemRecord, SystemRecord, QWhereClause> {
  QueryBuilder<SystemRecord, SystemRecord, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<SystemRecord, SystemRecord, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterWhereClause> idBetween(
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

extension SystemRecordQueryFilter
    on QueryBuilder<SystemRecord, SystemRecord, QFilterCondition> {
  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'activeDay'),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'activeDay'),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'activeDay',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'activeDay',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'activeDay',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'activeDay',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'activeDay',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'activeDay',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'activeDay',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'activeDay',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'activeDay', value: ''),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  activeDayIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'activeDay', value: ''),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  animationsEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'animationsEnabled', value: value),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  hapticsEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'hapticsEnabled', value: value),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition> idBetween(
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

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  onboardingCompleteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'onboardingComplete', value: value),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyEndsAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'penaltyEndsAt'),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyEndsAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'penaltyEndsAt'),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyEndsAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'penaltyEndsAt', value: value),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyEndsAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'penaltyEndsAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyEndsAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'penaltyEndsAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyEndsAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'penaltyEndsAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'penaltyStats',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'penaltyStats',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'penaltyStats',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'penaltyStats',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'penaltyStats',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'penaltyStats',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'penaltyStats',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'penaltyStats',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'penaltyStats', value: ''),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'penaltyStats', value: ''),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'penaltyStats', length, true, length, true);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'penaltyStats', 0, true, 0, true);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'penaltyStats', 0, false, 999999, true);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'penaltyStats', 0, true, length, include);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'penaltyStats', length, include, 999999, true);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  penaltyStatsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'penaltyStats',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  schemaVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'schemaVersion', value: value),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  schemaVersionGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'schemaVersion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  schemaVersionLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'schemaVersion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  schemaVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'schemaVersion',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterFilterCondition>
  tutorialPendingEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tutorialPending', value: value),
      );
    });
  }
}

extension SystemRecordQueryObject
    on QueryBuilder<SystemRecord, SystemRecord, QFilterCondition> {}

extension SystemRecordQueryLinks
    on QueryBuilder<SystemRecord, SystemRecord, QFilterCondition> {}

extension SystemRecordQuerySortBy
    on QueryBuilder<SystemRecord, SystemRecord, QSortBy> {
  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> sortByActiveDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activeDay', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> sortByActiveDayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activeDay', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByAnimationsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'animationsEnabled', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByAnimationsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'animationsEnabled', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByHapticsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByHapticsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByOnboardingComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingComplete', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByOnboardingCompleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingComplete', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> sortByPenaltyEndsAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penaltyEndsAt', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByPenaltyEndsAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penaltyEndsAt', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> sortBySchemaVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'schemaVersion', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortBySchemaVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'schemaVersion', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByTutorialPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tutorialPending', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  sortByTutorialPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tutorialPending', Sort.desc);
    });
  }
}

extension SystemRecordQuerySortThenBy
    on QueryBuilder<SystemRecord, SystemRecord, QSortThenBy> {
  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> thenByActiveDay() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activeDay', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> thenByActiveDayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activeDay', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByAnimationsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'animationsEnabled', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByAnimationsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'animationsEnabled', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByHapticsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByHapticsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByOnboardingComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingComplete', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByOnboardingCompleteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingComplete', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> thenByPenaltyEndsAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penaltyEndsAt', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByPenaltyEndsAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'penaltyEndsAt', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy> thenBySchemaVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'schemaVersion', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenBySchemaVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'schemaVersion', Sort.desc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByTutorialPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tutorialPending', Sort.asc);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QAfterSortBy>
  thenByTutorialPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tutorialPending', Sort.desc);
    });
  }
}

extension SystemRecordQueryWhereDistinct
    on QueryBuilder<SystemRecord, SystemRecord, QDistinct> {
  QueryBuilder<SystemRecord, SystemRecord, QDistinct> distinctByActiveDay({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'activeDay', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct>
  distinctByAnimationsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'animationsEnabled');
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct>
  distinctByHapticsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hapticsEnabled');
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct>
  distinctByOnboardingComplete() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'onboardingComplete');
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct>
  distinctByPenaltyEndsAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'penaltyEndsAt');
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct> distinctByPenaltyStats() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'penaltyStats');
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct>
  distinctBySchemaVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'schemaVersion');
    });
  }

  QueryBuilder<SystemRecord, SystemRecord, QDistinct>
  distinctByTutorialPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tutorialPending');
    });
  }
}

extension SystemRecordQueryProperty
    on QueryBuilder<SystemRecord, SystemRecord, QQueryProperty> {
  QueryBuilder<SystemRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SystemRecord, String?, QQueryOperations> activeDayProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'activeDay');
    });
  }

  QueryBuilder<SystemRecord, bool, QQueryOperations>
  animationsEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'animationsEnabled');
    });
  }

  QueryBuilder<SystemRecord, bool, QQueryOperations> hapticsEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hapticsEnabled');
    });
  }

  QueryBuilder<SystemRecord, bool, QQueryOperations>
  onboardingCompleteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'onboardingComplete');
    });
  }

  QueryBuilder<SystemRecord, DateTime?, QQueryOperations>
  penaltyEndsAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'penaltyEndsAt');
    });
  }

  QueryBuilder<SystemRecord, List<String>, QQueryOperations>
  penaltyStatsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'penaltyStats');
    });
  }

  QueryBuilder<SystemRecord, int, QQueryOperations> schemaVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'schemaVersion');
    });
  }

  QueryBuilder<SystemRecord, bool, QQueryOperations> tutorialPendingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tutorialPending');
    });
  }
}
