// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_template.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetQuestTemplateCollection on Isar {
  IsarCollection<QuestTemplate> get questTemplates => this.collection();
}

const QuestTemplateSchema = CollectionSchema(
  name: r'QuestTemplate',
  id: -4211283813924204044,
  properties: {
    r'isActive': PropertySchema(id: 0, name: r'isActive', type: IsarType.bool),
    r'statType': PropertySchema(
      id: 1,
      name: r'statType',
      type: IsarType.byte,
      enumMap: _QuestTemplatestatTypeEnumValueMap,
    ),
    r'title': PropertySchema(id: 2, name: r'title', type: IsarType.string),
    r'xpValue': PropertySchema(id: 3, name: r'xpValue', type: IsarType.long),
  },
  estimateSize: _questTemplateEstimateSize,
  serialize: _questTemplateSerialize,
  deserialize: _questTemplateDeserialize,
  deserializeProp: _questTemplateDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _questTemplateGetId,
  getLinks: _questTemplateGetLinks,
  attach: _questTemplateAttach,
  version: '3.1.0+1',
);

int _questTemplateEstimateSize(
  QuestTemplate object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _questTemplateSerialize(
  QuestTemplate object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.isActive);
  writer.writeByte(offsets[1], object.statType.index);
  writer.writeString(offsets[2], object.title);
  writer.writeLong(offsets[3], object.xpValue);
}

QuestTemplate _questTemplateDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuestTemplate();
  object.id = id;
  object.isActive = reader.readBool(offsets[0]);
  object.statType =
      _QuestTemplatestatTypeValueEnumMap[reader.readByteOrNull(offsets[1])] ??
      StatType.strength;
  object.title = reader.readString(offsets[2]);
  object.xpValue = reader.readLong(offsets[3]);
  return object;
}

P _questTemplateDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (_QuestTemplatestatTypeValueEnumMap[reader.readByteOrNull(
                offset,
              )] ??
              StatType.strength)
          as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _QuestTemplatestatTypeEnumValueMap = {
  'strength': 0,
  'intelligence': 1,
  'agility': 2,
  'vitality': 3,
  'perception': 4,
};
const _QuestTemplatestatTypeValueEnumMap = {
  0: StatType.strength,
  1: StatType.intelligence,
  2: StatType.agility,
  3: StatType.vitality,
  4: StatType.perception,
};

Id _questTemplateGetId(QuestTemplate object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _questTemplateGetLinks(QuestTemplate object) {
  return [];
}

void _questTemplateAttach(
  IsarCollection<dynamic> col,
  Id id,
  QuestTemplate object,
) {
  object.id = id;
}

extension QuestTemplateQueryWhereSort
    on QueryBuilder<QuestTemplate, QuestTemplate, QWhere> {
  QueryBuilder<QuestTemplate, QuestTemplate, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension QuestTemplateQueryWhere
    on QueryBuilder<QuestTemplate, QuestTemplate, QWhereClause> {
  QueryBuilder<QuestTemplate, QuestTemplate, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterWhereClause> idBetween(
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

extension QuestTemplateQueryFilter
    on QueryBuilder<QuestTemplate, QuestTemplate, QFilterCondition> {
  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition> idBetween(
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isActive', value: value),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  statTypeEqualTo(StatType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'statType', value: value),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  statTypeBetween(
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleLessThan(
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleBetween(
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleStartsWith(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleEndsWith(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleContains(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleMatches(String pattern, {bool caseSensitive = true}) {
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  xpValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'xpValue', value: value),
      );
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  xpValueLessThan(int value, {bool include = false}) {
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

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterFilterCondition>
  xpValueBetween(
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

extension QuestTemplateQueryObject
    on QueryBuilder<QuestTemplate, QuestTemplate, QFilterCondition> {}

extension QuestTemplateQueryLinks
    on QueryBuilder<QuestTemplate, QuestTemplate, QFilterCondition> {}

extension QuestTemplateQuerySortBy
    on QueryBuilder<QuestTemplate, QuestTemplate, QSortBy> {
  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy>
  sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> sortByStatType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy>
  sortByStatTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> sortByXpValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> sortByXpValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.desc);
    });
  }
}

extension QuestTemplateQuerySortThenBy
    on QueryBuilder<QuestTemplate, QuestTemplate, QSortThenBy> {
  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy>
  thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByStatType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy>
  thenByStatTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statType', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByXpValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.asc);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QAfterSortBy> thenByXpValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpValue', Sort.desc);
    });
  }
}

extension QuestTemplateQueryWhereDistinct
    on QueryBuilder<QuestTemplate, QuestTemplate, QDistinct> {
  QueryBuilder<QuestTemplate, QuestTemplate, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QDistinct> distinctByStatType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'statType');
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QDistinct> distinctByTitle({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuestTemplate, QuestTemplate, QDistinct> distinctByXpValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'xpValue');
    });
  }
}

extension QuestTemplateQueryProperty
    on QueryBuilder<QuestTemplate, QuestTemplate, QQueryProperty> {
  QueryBuilder<QuestTemplate, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<QuestTemplate, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<QuestTemplate, StatType, QQueryOperations> statTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'statType');
    });
  }

  QueryBuilder<QuestTemplate, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<QuestTemplate, int, QQueryOperations> xpValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'xpValue');
    });
  }
}
