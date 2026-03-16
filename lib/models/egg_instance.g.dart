// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'egg_instance.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetEggInstanceCollection on Isar {
  IsarCollection<EggInstance> get eggInstances => this.collection();
}

const EggInstanceSchema = CollectionSchema(
  name: r'EggInstance',
  id: 4196644995294146112,
  properties: {
    r'collectedAt': PropertySchema(
      id: 0,
      name: r'collectedAt',
      type: IsarType.dateTime,
    ),
    r'eggTypeId': PropertySchema(
      id: 1,
      name: r'eggTypeId',
      type: IsarType.string,
    )
  },
  estimateSize: _eggInstanceEstimateSize,
  serialize: _eggInstanceSerialize,
  deserialize: _eggInstanceDeserialize,
  deserializeProp: _eggInstanceDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _eggInstanceGetId,
  getLinks: _eggInstanceGetLinks,
  attach: _eggInstanceAttach,
  version: '3.1.0+1',
);

int _eggInstanceEstimateSize(
  EggInstance object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.eggTypeId.length * 3;
  return bytesCount;
}

void _eggInstanceSerialize(
  EggInstance object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.collectedAt);
  writer.writeString(offsets[1], object.eggTypeId);
}

EggInstance _eggInstanceDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = EggInstance();
  object.collectedAt = reader.readDateTime(offsets[0]);
  object.eggTypeId = reader.readString(offsets[1]);
  object.id = id;
  return object;
}

P _eggInstanceDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _eggInstanceGetId(EggInstance object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _eggInstanceGetLinks(EggInstance object) {
  return [];
}

void _eggInstanceAttach(
    IsarCollection<dynamic> col, Id id, EggInstance object) {
  object.id = id;
}

extension EggInstanceQueryWhereSort
    on QueryBuilder<EggInstance, EggInstance, QWhere> {
  QueryBuilder<EggInstance, EggInstance, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension EggInstanceQueryWhere
    on QueryBuilder<EggInstance, EggInstance, QWhereClause> {
  QueryBuilder<EggInstance, EggInstance, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<EggInstance, EggInstance, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterWhereClause> idBetween(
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

extension EggInstanceQueryFilter
    on QueryBuilder<EggInstance, EggInstance, QFilterCondition> {
  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      collectedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'collectedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      collectedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'collectedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      collectedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'collectedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      collectedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'collectedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eggTypeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'eggTypeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'eggTypeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'eggTypeId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'eggTypeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'eggTypeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'eggTypeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'eggTypeId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eggTypeId',
        value: '',
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition>
      eggTypeIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'eggTypeId',
        value: '',
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<EggInstance, EggInstance, QAfterFilterCondition> idBetween(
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
}

extension EggInstanceQueryObject
    on QueryBuilder<EggInstance, EggInstance, QFilterCondition> {}

extension EggInstanceQueryLinks
    on QueryBuilder<EggInstance, EggInstance, QFilterCondition> {}

extension EggInstanceQuerySortBy
    on QueryBuilder<EggInstance, EggInstance, QSortBy> {
  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> sortByCollectedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectedAt', Sort.asc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> sortByCollectedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectedAt', Sort.desc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> sortByEggTypeId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eggTypeId', Sort.asc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> sortByEggTypeIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eggTypeId', Sort.desc);
    });
  }
}

extension EggInstanceQuerySortThenBy
    on QueryBuilder<EggInstance, EggInstance, QSortThenBy> {
  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> thenByCollectedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectedAt', Sort.asc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> thenByCollectedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'collectedAt', Sort.desc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> thenByEggTypeId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eggTypeId', Sort.asc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> thenByEggTypeIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eggTypeId', Sort.desc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<EggInstance, EggInstance, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }
}

extension EggInstanceQueryWhereDistinct
    on QueryBuilder<EggInstance, EggInstance, QDistinct> {
  QueryBuilder<EggInstance, EggInstance, QDistinct> distinctByCollectedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'collectedAt');
    });
  }

  QueryBuilder<EggInstance, EggInstance, QDistinct> distinctByEggTypeId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'eggTypeId', caseSensitive: caseSensitive);
    });
  }
}

extension EggInstanceQueryProperty
    on QueryBuilder<EggInstance, EggInstance, QQueryProperty> {
  QueryBuilder<EggInstance, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<EggInstance, DateTime, QQueryOperations> collectedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'collectedAt');
    });
  }

  QueryBuilder<EggInstance, String, QQueryOperations> eggTypeIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eggTypeId');
    });
  }
}
