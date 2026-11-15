// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_record.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetQuestRecordCollection on Isar {
  IsarCollection<QuestRecord> get questRecords => this.collection();
}

const QuestRecordSchema = CollectionSchema(
  name: r'QuestRecord',
  id: 6582276728066506476,
  properties: {
    r'dateCreated': PropertySchema(
      id: 0,
      name: r'dateCreated',
      type: IsarType.dateTime,
    ),
    r'isCompleted': PropertySchema(
      id: 1,
      name: r'isCompleted',
      type: IsarType.bool,
    ),
    r'statType': PropertySchema(
      id: 2,
      name: r'statType',
      type: IsarType.byte,
      enumMap: _QuestRecordstatTypeEnumValueMap,
    ),
    r'templateId': PropertySchema(
      id: 3,
      name: r'templateId',
      type: IsarType.long,
    ),
    r'title': PropertySchema(id: 4, name: r'title', type: IsarType.string),
    r'xpValue': PropertySchema(id: 5, name: r'xpValue', type: IsarType.long),
  },
  estimateSize: _questRecordEstimateSize,
  serialize: _questRecordSerialize,
  deserialize: _questRecordDeserialize,
  deserializeProp: _questRecordDeserializeProp,
  idName: r'id',
  indexes: {
    r'isCompleted': IndexSchema(
      id: -7936144632215868537,
      name: r'isCompleted',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'isCompleted',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},
  getId: _questRecordGetId,
  getLinks: _questRecordGetLinks,
  attach: _questRecordAttach,
  version: '3.1.0+1',
);

int _questRecordEstimateSize(
  QuestRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _questRecordSerialize(
  QuestRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.dateCreated);
  writer.writeBool(offsets[1], object.isCompleted);
  writer.writeByte(offsets[2], object.statType.index);
  writer.writeLong(offsets[3], object.templateId);
  writer.writeString(offsets[4], object.title);
  writer.writeLong(offsets[5], object.xpValue);
}

QuestRecord _questRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuestRecord();
  object.dateCreated = reader.readDateTime(offsets[0]);
  object.id = id;
  object.isCompleted = reader.readBool(offsets[1]);
  object.statType =
      _QuestRecordstatTypeValueEnumMap[reader.readByteOrNull(offsets[2])] ??
      StatType.strength;
  object.templateId = reader.readLongOrNull(offsets[3]);
  object.title = reader.readString(offsets[4]);
  object.xpValue = reader.readLong(offsets[5]);
  return object;
}

P _questRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (_QuestRecordstatTypeValueEnumMap[reader.readByteOrNull(offset)] ??
              StatType.strength)
          as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _QuestRecordstatTypeEnumValueMap = {
  'strength': 0,
  'intelligence': 1,
  'agility': 2,
  'vitality': 3,
  'perception': 4,
};
const _QuestRecordstatTypeValueEnumMap = {
  0: StatType.strength,
  1: StatType.intelligence,
  2: StatType.agility,
  3: StatType.vitality,
  4: StatType.perception,
};

Id _questRecordGetId(QuestRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _questRecordGetLinks(QuestRecord object) {
  return [];
}

void _questRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  QuestRecord object,
) {
  object.id = id;
}

extension QuestRecordQueryWhereSort
    on QueryBuilder<QuestRecord, QuestRecord, QWhere> {
  QueryBuilder<QuestRecord, QuestRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhere> anyIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'isCompleted'),
      );
    });
  }
}

extension QuestRecordQueryWhere
    on QueryBuilder<QuestRecord, QuestRecord, QWhereClause> {
  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause> idBetween(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause> isCompletedEqualTo(
    bool isCompleted,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'isCompleted',
          value: [isCompleted],
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterWhereClause>
  isCompletedNotEqualTo(bool isCompleted) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isCompleted',
                lower: [],
                upper: [isCompleted],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isCompleted',
                lower: [isCompleted],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isCompleted',
                lower: [isCompleted],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isCompleted',
                lower: [],
                upper: [isCompleted],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension QuestRecordQueryFilter
    on QueryBuilder<QuestRecord, QuestRecord, QFilterCondition> {
  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  dateCreatedEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'dateCreated', value: value),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  dateCreatedGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dateCreated',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  dateCreatedLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dateCreated',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  dateCreatedBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dateCreated',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> idBetween(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  isCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isCompleted', value: value),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> statTypeEqualTo(
    StatType value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'statType', value: value),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  statTypeGreaterThan(StatType value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'statType',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  statTypeLessThan(StatType value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'statType',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> statTypeBetween(
    StatType lower,
    StatType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'statType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  templateIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'templateId'),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  templateIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'templateId'),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  templateIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'templateId', value: value),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  templateIdGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'templateId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  templateIdLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'templateId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  templateIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'templateId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleEqualTo(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  titleGreaterThan(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleLessThan(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleBetween(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleStartsWith(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleEndsWith(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleContains(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleMatches(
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

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> xpValueEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'xpValue', value: value),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition>
  xpValueGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'xpValue',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> xpValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'xpValue',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterFilterCondition> xpValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'xpValue',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension QuestRecordQueryObject
    on QueryBuilder<QuestRecord, QuestRecord, QFilterCondition> {}

extension QuestRecordQueryLinks
    on QueryBuilder<QuestRecord, QuestRecord, QFilterCondition> {}

extension QuestRecordQuerySortBy
    on QueryBuilder<QuestRecord, QuestRecord, QSortBy> {
  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByDateCreated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateCreated', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByDateCreatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateCreated', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByIsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByStatType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByStatTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByTemplateId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'templateId', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByTemplateIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'templateId', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByXpValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> sortByXpValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.desc);
    });
  }
}

extension QuestRecordQuerySortThenBy
    on QueryBuilder<QuestRecord, QuestRecord, QSortThenBy> {
  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByDateCreated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateCreated', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByDateCreatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dateCreated', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByIsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCompleted', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByStatType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByStatTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByTemplateId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'templateId', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByTemplateIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'templateId', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByXpValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.asc);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QAfterSortBy> thenByXpValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.desc);
    });
  }
}

extension QuestRecordQueryWhereDistinct
    on QueryBuilder<QuestRecord, QuestRecord, QDistinct> {
  QueryBuilder<QuestRecord, QuestRecord, QDistinct> distinctByDateCreated() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dateCreated');
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QDistinct> distinctByIsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isCompleted');
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QDistinct> distinctByStatType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'statType');
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QDistinct> distinctByTemplateId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'templateId');
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QDistinct> distinctByTitle({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestRecord, QuestRecord, QDistinct> distinctByXpValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'xpValue');
    });
  }
}

extension QuestRecordQueryProperty
    on QueryBuilder<QuestRecord, QuestRecord, QQueryProperty> {
  QueryBuilder<QuestRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<QuestRecord, DateTime, QQueryOperations> dateCreatedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dateCreated');
    });
  }

  QueryBuilder<QuestRecord, bool, QQueryOperations> isCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isCompleted');
    });
  }

  QueryBuilder<QuestRecord, StatType, QQueryOperations> statTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'statType');
    });
  }

  QueryBuilder<QuestRecord, int?, QQueryOperations> templateIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'templateId');
    });
  }

  QueryBuilder<QuestRecord, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<QuestRecord, int, QQueryOperations> xpValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'xpValue');
    });
  }
}
