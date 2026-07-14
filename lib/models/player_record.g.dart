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
    r'agi': PropertySchema(
      id: 0,
      name: r'agi',
      type: IsarType.long,
    ),
    r'availablePoints': PropertySchema(
      id: 1,
      name: r'availablePoints',
      type: IsarType.long,
    ),
    r'intStat': PropertySchema(
      id: 2,
      name: r'intStat',
      type: IsarType.long,
    ),
    r'level': PropertySchema(
      id: 3,
      name: r'level',
      type: IsarType.long,
    ),
    r'sen': PropertySchema(
      id: 4,
      name: r'sen',
      type: IsarType.long,
    ),
    r'str': PropertySchema(
      id: 5,
      name: r'str',
      type: IsarType.long,
    ),
    r'vit': PropertySchema(
      id: 6,
      name: r'vit',
      type: IsarType.long,
    )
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
  return bytesCount;
}

void _playerRecordSerialize(
  PlayerRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.agi);
  writer.writeLong(offsets[1], object.availablePoints);
  writer.writeLong(offsets[2], object.intStat);
  writer.writeLong(offsets[3], object.level);
  writer.writeLong(offsets[4], object.sen);
  writer.writeLong(offsets[5], object.str);
  writer.writeLong(offsets[6], object.vit);
}

PlayerRecord _playerRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PlayerRecord();
  object.agi = reader.readLong(offsets[0]);
  object.availablePoints = reader.readLong(offsets[1]);
  object.id = id;
  object.intStat = reader.readLong(offsets[2]);
  object.level = reader.readLong(offsets[3]);
  object.sen = reader.readLong(offsets[4]);
  object.str = reader.readLong(offsets[5]);
  object.vit = reader.readLong(offsets[6]);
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
      return (reader.readLong(offset)) as P;
    case 6:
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
    IsarCollection<dynamic> col, Id id, PlayerRecord object) {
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
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idNotEqualTo(
      Id id) {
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
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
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
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PlayerRecordQueryFilter
    on QueryBuilder<PlayerRecord, PlayerRecord, QFilterCondition> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> agiEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'agi',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      agiGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'agi',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> agiLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'agi',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> agiBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'agi',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      availablePointsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'availablePoints',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      availablePointsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'availablePoints',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      availablePointsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'availablePoints',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      availablePointsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'availablePoints',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      intStatEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'intStat',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      intStatGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'intStat',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      intStatLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'intStat',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      intStatBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'intStat',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> levelEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      levelGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> levelLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> levelBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'level',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> senEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sen',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      senGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sen',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> senLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sen',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> senBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sen',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> strEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'str',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      strGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'str',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> strLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'str',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> strBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'str',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> vitEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vit',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition>
      vitGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vit',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> vitLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vit',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterFilterCondition> vitBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vit',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PlayerRecordQueryObject
    on QueryBuilder<PlayerRecord, PlayerRecord, QFilterCondition> {}

extension PlayerRecordQueryLinks
    on QueryBuilder<PlayerRecord, PlayerRecord, QFilterCondition> {}

extension PlayerRecordQuerySortBy
    on QueryBuilder<PlayerRecord, PlayerRecord, QSortBy> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByAgi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agi', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByAgiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agi', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
      sortByAvailablePoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'availablePoints', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
      sortByAvailablePointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'availablePoints', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByIntStat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intStat', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByIntStatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intStat', Sort.desc);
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortBySen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sen', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortBySenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sen', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByStr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'str', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByStrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'str', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByVit() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vit', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> sortByVitDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vit', Sort.desc);
    });
  }
}

extension PlayerRecordQuerySortThenBy
    on QueryBuilder<PlayerRecord, PlayerRecord, QSortThenBy> {
  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByAgi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agi', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByAgiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'agi', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
      thenByAvailablePoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'availablePoints', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy>
      thenByAvailablePointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'availablePoints', Sort.desc);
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByIntStat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intStat', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByIntStatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'intStat', Sort.desc);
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

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenBySen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sen', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenBySenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sen', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByStr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'str', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByStrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'str', Sort.desc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByVit() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vit', Sort.asc);
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QAfterSortBy> thenByVitDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vit', Sort.desc);
    });
  }
}

extension PlayerRecordQueryWhereDistinct
    on QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> {
  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByAgi() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'agi');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct>
      distinctByAvailablePoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'availablePoints');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByIntStat() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'intStat');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'level');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctBySen() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sen');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByStr() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'str');
    });
  }

  QueryBuilder<PlayerRecord, PlayerRecord, QDistinct> distinctByVit() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vit');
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

  QueryBuilder<PlayerRecord, int, QQueryOperations> agiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'agi');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> availablePointsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'availablePoints');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> intStatProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'intStat');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> levelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'level');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> senProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sen');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> strProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'str');
    });
  }

  QueryBuilder<PlayerRecord, int, QQueryOperations> vitProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vit');
    });
  }
}
