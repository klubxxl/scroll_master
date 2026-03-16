// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_instance.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPetInstanceCollection on Isar {
  IsarCollection<PetInstance> get petInstances => this.collection();
}

const PetInstanceSchema = CollectionSchema(
  name: r'PetInstance',
  id: 8351327132742532446,
  properties: {
    r'attack': PropertySchema(
      id: 0,
      name: r'attack',
      type: IsarType.long,
    ),
    r'health': PropertySchema(
      id: 1,
      name: r'health',
      type: IsarType.long,
    ),
    r'level': PropertySchema(
      id: 2,
      name: r'level',
      type: IsarType.long,
    ),
    r'speciesId': PropertySchema(
      id: 3,
      name: r'speciesId',
      type: IsarType.string,
    )
  },
  estimateSize: _petInstanceEstimateSize,
  serialize: _petInstanceSerialize,
  deserialize: _petInstanceDeserialize,
  deserializeProp: _petInstanceDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _petInstanceGetId,
  getLinks: _petInstanceGetLinks,
  attach: _petInstanceAttach,
  version: '3.1.0+1',
);

int _petInstanceEstimateSize(
  PetInstance object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.speciesId.length * 3;
  return bytesCount;
}

void _petInstanceSerialize(
  PetInstance object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.attack);
  writer.writeLong(offsets[1], object.health);
  writer.writeLong(offsets[2], object.level);
  writer.writeString(offsets[3], object.speciesId);
}

PetInstance _petInstanceDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PetInstance();
  object.attack = reader.readLong(offsets[0]);
  object.health = reader.readLong(offsets[1]);
  object.id = id;
  object.level = reader.readLong(offsets[2]);
  object.speciesId = reader.readString(offsets[3]);
  return object;
}

P _petInstanceDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _petInstanceGetId(PetInstance object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _petInstanceGetLinks(PetInstance object) {
  return [];
}

void _petInstanceAttach(
    IsarCollection<dynamic> col, Id id, PetInstance object) {
  object.id = id;
}

extension PetInstanceQueryWhereSort
    on QueryBuilder<PetInstance, PetInstance, QWhere> {
  QueryBuilder<PetInstance, PetInstance, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PetInstanceQueryWhere
    on QueryBuilder<PetInstance, PetInstance, QWhereClause> {
  QueryBuilder<PetInstance, PetInstance, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<PetInstance, PetInstance, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterWhereClause> idBetween(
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

extension PetInstanceQueryFilter
    on QueryBuilder<PetInstance, PetInstance, QFilterCondition> {
  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> attackEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'attack',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      attackGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'attack',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> attackLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'attack',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> attackBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'attack',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> healthEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'health',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      healthGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'health',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> healthLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'health',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> healthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'health',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> levelEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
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

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> levelLessThan(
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

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition> levelBetween(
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

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'speciesId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'speciesId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'speciesId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'speciesId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'speciesId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'speciesId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'speciesId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'speciesId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'speciesId',
        value: '',
      ));
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterFilterCondition>
      speciesIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'speciesId',
        value: '',
      ));
    });
  }
}

extension PetInstanceQueryObject
    on QueryBuilder<PetInstance, PetInstance, QFilterCondition> {}

extension PetInstanceQueryLinks
    on QueryBuilder<PetInstance, PetInstance, QFilterCondition> {}

extension PetInstanceQuerySortBy
    on QueryBuilder<PetInstance, PetInstance, QSortBy> {
  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortByAttack() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attack', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortByAttackDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attack', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortByHealth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortByHealthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortByLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortBySpeciesId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'speciesId', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> sortBySpeciesIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'speciesId', Sort.desc);
    });
  }
}

extension PetInstanceQuerySortThenBy
    on QueryBuilder<PetInstance, PetInstance, QSortThenBy> {
  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByAttack() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attack', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByAttackDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attack', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByHealth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByHealthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenByLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'level', Sort.desc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenBySpeciesId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'speciesId', Sort.asc);
    });
  }

  QueryBuilder<PetInstance, PetInstance, QAfterSortBy> thenBySpeciesIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'speciesId', Sort.desc);
    });
  }
}

extension PetInstanceQueryWhereDistinct
    on QueryBuilder<PetInstance, PetInstance, QDistinct> {
  QueryBuilder<PetInstance, PetInstance, QDistinct> distinctByAttack() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'attack');
    });
  }

  QueryBuilder<PetInstance, PetInstance, QDistinct> distinctByHealth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'health');
    });
  }

  QueryBuilder<PetInstance, PetInstance, QDistinct> distinctByLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'level');
    });
  }

  QueryBuilder<PetInstance, PetInstance, QDistinct> distinctBySpeciesId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'speciesId', caseSensitive: caseSensitive);
    });
  }
}

extension PetInstanceQueryProperty
    on QueryBuilder<PetInstance, PetInstance, QQueryProperty> {
  QueryBuilder<PetInstance, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PetInstance, int, QQueryOperations> attackProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'attack');
    });
  }

  QueryBuilder<PetInstance, int, QQueryOperations> healthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'health');
    });
  }

  QueryBuilder<PetInstance, int, QQueryOperations> levelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'level');
    });
  }

  QueryBuilder<PetInstance, String, QQueryOperations> speciesIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'speciesId');
    });
  }
}
