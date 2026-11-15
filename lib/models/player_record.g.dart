// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPlayerRecordCollection on Isar {
  IsarCollection<PlayerRecord> get playerRecords => this.collection();
}

const PlayerRecordSchema = CollectionSchema(
  name: r'PlayerRecord',
  id: 2018535135121942839,
  properties: {
    r'agiXp': PropertySchema(id: 0, name: r'agiXp', type: IsarType.long),
    r'agility': PropertySchema(id: 1, name: r'agility', type: IsarType.long),
    r'currentXp': PropertySchema(
      id: 2,
      name: r'currentXp',
      type: IsarType.long,
    ),
    r'intXp': PropertySchema(id: 3, name: r'intXp', type: IsarType.long),
    r'intelligence': PropertySchema(
      id: 4,
      name: r'intelligence',
      type: IsarType.long,
    ),
    r'lastDailyRewardDate': PropertySchema(
      id: 5,
      name: r'lastDailyRewardDate',
      type: IsarType.string,
    ),
    r'level': PropertySchema(id: 6, name: r'level', type: IsarType.long),
    r'name': PropertySchema(id: 7, name: r'name', type: IsarType.string),
    r'perception': PropertySchema(
      id: 8,
      name: r'perception',
      type: IsarType.long,
    ),
    r'personalGoal': PropertySchema(
      id: 9,
      name: r'personalGoal',
      type: IsarType.string,
    ),
    r'rank': PropertySchema(id: 10, name: r'rank', type: IsarType.string),
    r'senXp': PropertySchema(id: 11, name: r'senXp', type: IsarType.long),
    r'strXp': PropertySchema(id: 12, name: r'strXp', type: IsarType.long),
    r'strength': PropertySchema(id: 13, name: r'strength', type: IsarType.long),
    r'targetXp': PropertySchema(id: 14, name: r'targetXp', type: IsarType.long),
    r'unspentStatPoints': PropertySchema(
      id: 15,
      name: r'unspentStatPoints',
      type: IsarType.long,
    ),
    r'vitXp': PropertySchema(id: 16, name: r'vitXp', type: IsarType.long),
    r'vitality': PropertySchema(id: 17, name: r'vitality', type: IsarType.long),
  },
  estimateSize: _playerRecordEstimateSize,
  serialize: _playerRecordSerialize,
  deserialize: _playerRecordDeserialize,
  deserializeProp: _playerRecordDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _playerRecordGetId,
  getLinks: _playerRecordGetLinks,
  attach: _playerRecordAttach,
  version: '3.1.0+1',
);

int _playerRecordEstimateSize(
  PlayerRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.lastDailyRewardDate;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  {
    final value = object.personalGoal;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.rank.length * 3;
  return bytesCount;
}

void _playerRecordSerialize(
  PlayerRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.agiXp);
  writer.writeLong(offsets[1], object.agility);
  writer.writeLong(offsets[2], object.currentXp);
  writer.writeLong(offsets[3], object.intXp);
  writer.writeLong(offsets[4], object.intelligence);
  writer.writeString(offsets[5], object.lastDailyRewardDate);
  writer.writeLong(offsets[6], object.level);
  writer.writeString(offsets[7], object.name);
  writer.writeLong(offsets[8], object.perception);
  writer.writeString(offsets[9], object.personalGoal);
  writer.writeString(offsets[10], object.rank);
  writer.writeLong(offsets[11], object.senXp);
  writer.writeLong(offsets[12], object.strXp);
  writer.writeLong(offsets[13], object.strength);
  writer.writeLong(offsets[14], object.targetXp);
  writer.writeLong(offsets[15], object.unspentStatPoints);
  writer.writeLong(offsets[16], object.vitXp);
  writer.writeLong(offsets[17], object.vitality);
}

PlayerRecord _playerRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PlayerRecord();
  object.agiXp = reader.readLong(offsets[0]);
  object.agility = reader.readLong(offsets[1]);
  object.currentXp = reader.readLong(offsets[2]);
  object.id = id;
  object.intXp = reader.readLong(offsets[3]);
  object.intelligence = reader.readLong(offsets[4]);
  object.lastDailyRewardDate = reader.readStringOrNull(offsets[5]);
  object.level = reader.readLong(offsets[6]);
  object.name = reader.readString(offsets[7]);
  object.perception = reader.readLong(offsets[8]);
  object.personalGoal = reader.readStringOrNull(offsets[9]);
  object.rank = reader.readString(offsets[10]);
  object.senXp = reader.readLong(offsets[11]);
  object.strXp = reader.readLong(offsets[12]);
  object.strength = reader.readLong(offsets[13]);
  object.targetXp = reader.readLong(offsets[14]);
  object.unspentStatPoints = reader.readLong(offsets[15]);
  object.vitXp = reader.readLong(offsets[16]);
  object.vitality = reader.readLong(offsets[17]);
  return object;
}

P _playerRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readLong(offset)) as P;
    case 12:
      return (reader.readLong(offset)) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    case 14:
      return (reader.readLong(offset)) as P;
    case 15:
      return (reader.readLong(offset)) as P;
    case 16:
      return (reader.readLong(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _playerRecordGetId(PlayerRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _playerRecordGetLinks(PlayerRecord object) {
  return [];
}

void _playerRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  PlayerRecord object,
) {
  object.id = id;
}

extension PlayerRecordQueryWhereSort
    on QueryBuilder<PlayerRecord, PlayerRecord, QWhere> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PlayerRecordQueryWhere
    on QueryBuilder<PlayerRecord, PlayerRecord, QWhereClause> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idBetween(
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

extension PlayerRecordQueryFilter
    on QueryBuilder<PlayerRecord, PlayerRecord, QFilterCondition> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> agiXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'agiXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  agiXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'agiXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> agiXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'agiXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> agiXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'agiXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  agilityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'agility', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  agilityGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'agility',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  agilityLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'agility',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  agilityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'agility',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  currentXpEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currentXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  currentXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currentXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  currentXpLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currentXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  currentXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currentXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> intXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'intXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  intXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'intXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> intXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'intXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> intXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'intXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  intelligenceEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'intelligence', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  intelligenceGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'intelligence',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  intelligenceLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'intelligence',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  intelligenceBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'intelligence',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'lastDailyRewardDate'),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'lastDailyRewardDate'),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lastDailyRewardDate',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastDailyRewardDate',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastDailyRewardDate',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastDailyRewardDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lastDailyRewardDate',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lastDailyRewardDate',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lastDailyRewardDate',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lastDailyRewardDate',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastDailyRewardDate', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  lastDailyRewardDateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          property: r'lastDailyRewardDate',
          value: '',
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> levelEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'level', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  levelGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'level',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> levelLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'level',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> levelBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'level',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  nameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> nameContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> nameMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'name',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  perceptionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'perception', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  perceptionGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'perception',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  perceptionLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'perception',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  perceptionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'perception',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'personalGoal'),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'personalGoal'),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'personalGoal',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'personalGoal',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'personalGoal',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'personalGoal',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'personalGoal',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'personalGoal',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'personalGoal',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'personalGoal',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'personalGoal', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  personalGoalIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'personalGoal', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> rankEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'rank',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  rankGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rank',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> rankLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rank',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> rankBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rank',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  rankStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'rank',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> rankEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'rank',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> rankContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'rank',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> rankMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'rank',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  rankIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rank', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  rankIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rank', value: ''),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> senXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'senXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  senXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'senXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> senXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'senXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> senXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'senXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> strXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'strXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  strXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'strXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> strXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'strXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> strXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'strXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  strengthEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'strength', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  strengthGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'strength',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  strengthLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'strength',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  strengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'strength',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  targetXpEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  targetXpLessThan(int value, {bool include = false}) {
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  targetXpBetween(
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  unspentStatPointsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'unspentStatPoints', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  unspentStatPointsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'unspentStatPoints',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  unspentStatPointsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'unspentStatPoints',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  unspentStatPointsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'unspentStatPoints',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> vitXpEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'vitXp', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  vitXpGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'vitXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> vitXpLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'vitXp',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> vitXpBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'vitXp',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  vitalityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'vitality', value: value),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  vitalityGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'vitality',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  vitalityLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'vitality',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
  vitalityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'vitality',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PlayerRecordQueryObject
    on QueryBuilder<PlayerRecord, PlayerRecord, QFilterCondition> {}

extension PlayerRecordQueryLinks
    on QueryBuilder<PlayerRecord, PlayerRecord, QFilterCondition> {}

extension PlayerRecordQuerySortBy
    on QueryBuilder<PlayerRecord, PlayerRecord, QSortBy> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByAgiXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agiXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByAgiXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agiXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByAgility() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agility', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByAgilityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agility', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByCurrentXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByCurrentXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByIntXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByIntXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByIntelligence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intelligence', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByIntelligenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intelligence', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByLastDailyRewardDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastDailyRewardDate', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByLastDailyRewardDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastDailyRewardDate', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByPerception() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perception', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByPerceptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perception', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByPersonalGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'personalGoal', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByPersonalGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'personalGoal', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByRank() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rank', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByRankDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rank', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortBySenXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'senXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortBySenXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'senXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByStrXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByStrXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByStrength() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strength', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByStrengthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strength', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByTargetXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByTargetXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByUnspentStatPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unspentStatPoints', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  sortByUnspentStatPointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unspentStatPoints', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByVitXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByVitXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByVitality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitality', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByVitalityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitality', Sort.desc);
    });
  }
}

extension PlayerRecordQuerySortThenBy
    on QueryBuilder<PlayerRecord, PlayerRecord, QSortThenBy> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByAgiXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agiXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByAgiXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agiXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByAgility() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agility', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByAgilityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agility', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByCurrentXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByCurrentXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByIntXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByIntXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByIntelligence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intelligence', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByIntelligenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intelligence', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByLastDailyRewardDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastDailyRewardDate', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByLastDailyRewardDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastDailyRewardDate', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByPerception() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perception', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByPerceptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perception', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByPersonalGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'personalGoal', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByPersonalGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'personalGoal', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByRank() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rank', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByRankDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rank', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenBySenXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'senXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenBySenXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'senXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByStrXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByStrXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByStrength() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strength', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByStrengthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'strength', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByTargetXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByTargetXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByUnspentStatPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unspentStatPoints', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
  thenByUnspentStatPointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unspentStatPoints', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByVitXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitXp', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByVitXpDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitXp', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByVitality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitality', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByVitalityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vitality', Sort.desc);
    });
  }
}

extension PlayerRecordQueryWhereDistinct
    on QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> {
  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByAgiXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'agiXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByAgility() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'agility');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByCurrentXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByIntXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'intXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByIntelligence() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'intelligence');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct>
  distinctByLastDailyRewardDate({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'lastDailyRewardDate',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'level');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByPerception() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'perception');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByPersonalGoal({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'personalGoal', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByRank({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rank', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctBySenXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'senXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByStrXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'strXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByStrength() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'strength');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByTargetXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct>
  distinctByUnspentStatPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unspentStatPoints');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByVitXp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vitXp');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByVitality() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vitality');
    });
  }
}

extension PlayerRecordQueryProperty
    on QueryBuilder<PlayerRecord, PlayerRecord, QQueryProperty> {
  QueryBuilder<PlayerRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> agiXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'agiXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> agilityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'agility');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> currentXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> intXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'intXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> intelligenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'intelligence');
    });
  }

  QueryBuilder<PlayerRecord, String?, QQueryOperations>
  lastDailyRewardDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastDailyRewardDate');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> levelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'level');
    });
  }

  QueryBuilder<PlayerRecord, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> perceptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'perception');
    });
  }

  QueryBuilder<PlayerRecord, String?, QQueryOperations> personalGoalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'personalGoal');
    });
  }

  QueryBuilder<PlayerRecord, String, QQueryOperations> rankProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rank');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> senXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'senXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> strXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'strXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> strengthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'strength');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> targetXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations>
  unspentStatPointsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unspentStatPoints');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> vitXpProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vitXp');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> vitalityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vitality');
    });
  }
}
