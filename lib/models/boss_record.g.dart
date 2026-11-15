// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'boss_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetBossRecordCollection on Isar {
  IsarCollection<BossRecord> get bossRecords => this.collection();
}

const BossRecordSchema = CollectionSchema(
  name: r'BossRecord',
  id: 5606822254299075147,
  properties: {
    r'damage': PropertySchema(id: 0, name: r'damage', type: IsarType.long),
    r'defeatedAt': PropertySchema(
      id: 1,
      name: r'defeatedAt',
      type: IsarType.dateTime,
    ),
    r'retired': PropertySchema(id: 2, name: r'retired', type: IsarType.bool),
    r'rewardXp': PropertySchema(id: 3, name: r'rewardXp', type: IsarType.long),
    r'startedAt': PropertySchema(
      id: 4,
      name: r'startedAt',
      type: IsarType.dateTime,
    ),
    r'targetXp': PropertySchema(id: 5, name: r'targetXp', type: IsarType.long),
    r'title': PropertySchema(id: 6, name: r'title', type: IsarType.string),
  },
  estimateSize: _bossRecordEstimateSize,
  serialize: _bossRecordSerialize,
  deserialize: _bossRecordDeserialize,
  deserializeProp: _bossRecordDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _bossRecordGetId,
  getLinks: _bossRecordGetLinks,
  attach: _bossRecordAttach,
  version: '3.1.0+1',
);

int _bossRecordEstimateSize(
  BossRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _bossRecordSerialize(
  BossRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.damage);
  writer.writeDateTime(offsets[1], object.defeatedAt);
  writer.writeBool(offsets[2], object.retired);
  writer.writeLong(offsets[3], object.rewardXp);
  writer.writeDateTime(offsets[4], object.startedAt);
  writer.writeLong(offsets[5], object.targetXp);
  writer.writeString(offsets[6], object.title);
}

BossRecord _bossRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BossRecord();
  object.damage = reader.readLong(offsets[0]);
  object.defeatedAt = reader.readDateTimeOrNull(offsets[1]);
  object.id = id;
  object.retired = reader.readBool(offsets[2]);
  object.rewardXp = reader.readLong(offsets[3]);
  object.startedAt = reader.readDateTime(offsets[4]);
  object.targetXp = reader.readLong(offsets[5]);
  object.title = reader.readString(offsets[6]);
  return object;
}

P _bossRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _bossRecordGetId(BossRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _bossRecordGetLinks(BossRecord object) {
  return [];
}

void _bossRecordAttach(IsarCollection<dynamic> col, Id id, BossRecord object) {
  object.id = id;
}

extension BossRecordQueryWhereSort
    on QueryBuilder<BossRecord, BossRecord, QWhere> {
  QueryBuilder<BossRecord, BossRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension BossRecordQueryWhere
    on QueryBuilder<BossRecord, BossRecord, QWhereClause> {
  QueryBuilder<BossRecord, BossRecord, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<BossRecord, BossRecord, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterWhereClause> idBetween(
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

extension BossRecordQueryFilter
    on QueryBuilder<BossRecord, BossRecord, QFilterCondition> {
  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> damageEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'damage', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> damageGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'damage',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> damageLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'damage',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> damageBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'damage',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  defeatedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'defeatedAt'),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  defeatedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'defeatedAt'),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> defeatedAtEqualTo(
    DateTime? value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'defeatedAt', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  defeatedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'defeatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  defeatedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'defeatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> defeatedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'defeatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> idBetween(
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

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> retiredEqualTo(
    bool value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'retired', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> rewardXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rewardXp', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  rewardXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rewardXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> rewardXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rewardXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> rewardXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rewardXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> startedAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'startedAt', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  startedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'startedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> startedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'startedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> startedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'startedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> targetXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetXp', value: value),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  targetXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'targetXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> targetXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'targetXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> targetXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'targetXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'title',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'title',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterFilterCondition>
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }
}

extension BossRecordQueryObject
    on QueryBuilder<BossRecord, BossRecord, QFilterCondition> {}

extension BossRecordQueryLinks
    on QueryBuilder<BossRecord, BossRecord, QFilterCondition> {}

extension BossRecordQuerySortBy
    on QueryBuilder<BossRecord, BossRecord, QSortBy> {
  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByDamage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'damage', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByDamageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'damage', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByDefeatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defeatedAt', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByDefeatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defeatedAt', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByRetired() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'retired', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByRetiredDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'retired', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByRewardXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardXp', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByRewardXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardXp', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByStartedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByTargetXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByTargetXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }
}

extension BossRecordQuerySortThenBy
    on QueryBuilder<BossRecord, BossRecord, QSortThenBy> {
  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByDamage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'damage', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByDamageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'damage', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByDefeatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defeatedAt', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByDefeatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defeatedAt', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByRetired() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'retired', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByRetiredDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'retired', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByRewardXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardXp', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByRewardXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardXp', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByStartedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByTargetXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByTargetXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.desc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<BossRecord, BossRecord, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }
}

extension BossRecordQueryWhereDistinct
    on QueryBuilder<BossRecord, BossRecord, QDistinct> {
  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByDamage() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'damage');
    });
  }

  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByDefeatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defeatedAt');
    });
  }

  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByRetired() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'retired');
    });
  }

  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByRewardXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rewardXp');
    });
  }

  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startedAt');
    });
  }

  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByTargetXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetXp');
    });
  }

  QueryBuilder<BossRecord, BossRecord, QDistinct> distinctByTitle({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }
}

extension BossRecordQueryProperty
    on QueryBuilder<BossRecord, BossRecord, QQueryProperty> {
  QueryBuilder<BossRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<BossRecord, int, QQueryOperations> damageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'damage');
    });
  }

  QueryBuilder<BossRecord, DateTime?, QQueryOperations> defeatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defeatedAt');
    });
  }

  QueryBuilder<BossRecord, bool, QQueryOperations> retiredProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'retired');
    });
  }

  QueryBuilder<BossRecord, int, QQueryOperations> rewardXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rewardXp');
    });
  }

  QueryBuilder<BossRecord, DateTime, QQueryOperations> startedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startedAt');
    });
  }

  QueryBuilder<BossRecord, int, QQueryOperations> targetXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetXp');
    });
  }

  QueryBuilder<BossRecord, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }
}
