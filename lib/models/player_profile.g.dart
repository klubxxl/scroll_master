// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_profile.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPlayerProfileCollection on Isar {
  IsarCollection<PlayerProfile> get playerProfiles => this.collection();
}

const PlayerProfileSchema = CollectionSchema(
  name: r'PlayerProfile',
  id: -7715882953709164590,
  properties: {
    r'bossesDefeated': PropertySchema(
      id: 0,
      name: r'bossesDefeated',
      type: IsarType.long,
    ),
    r'currentWorld': PropertySchema(
      id: 1,
      name: r'currentWorld',
      type: IsarType.long,
    ),
    r'currentWorldDistance': PropertySchema(
      id: 2,
      name: r'currentWorldDistance',
      type: IsarType.long,
    ),
    r'saveVersion': PropertySchema(
      id: 3,
      name: r'saveVersion',
      type: IsarType.long,
    ),
    r'totalEggsCollected': PropertySchema(
      id: 4,
      name: r'totalEggsCollected',
      type: IsarType.long,
    )
  },
  estimateSize: _playerProfileEstimateSize,
  serialize: _playerProfileSerialize,
  deserialize: _playerProfileDeserialize,
  deserializeProp: _playerProfileDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _playerProfileGetId,
  getLinks: _playerProfileGetLinks,
  attach: _playerProfileAttach,
  version: '3.1.0+1',
);

int _playerProfileEstimateSize(
  PlayerProfile object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _playerProfileSerialize(
  PlayerProfile object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.bossesDefeated);
  writer.writeLong(offsets[1], object.currentWorld);
  writer.writeLong(offsets[2], object.currentWorldDistance);
  writer.writeLong(offsets[3], object.saveVersion);
  writer.writeLong(offsets[4], object.totalEggsCollected);
}

PlayerProfile _playerProfileDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PlayerProfile();
  object.bossesDefeated = reader.readLong(offsets[0]);
  object.currentWorld = reader.readLong(offsets[1]);
  object.currentWorldDistance = reader.readLong(offsets[2]);
  object.id = id;
  object.saveVersion = reader.readLong(offsets[3]);
  object.totalEggsCollected = reader.readLong(offsets[4]);
  return object;
}

P _playerProfileDeserializeProp<P>(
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
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _playerProfileGetId(PlayerProfile object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _playerProfileGetLinks(PlayerProfile object) {
  return [];
}

void _playerProfileAttach(
    IsarCollection<dynamic> col, Id id, PlayerProfile object) {
  object.id = id;
}

extension PlayerProfileQueryWhereSort
    on QueryBuilder<PlayerProfile, PlayerProfile, QWhere> {
  QueryBuilder<PlayerProfile, PlayerProfile, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PlayerProfileQueryWhere
    on QueryBuilder<PlayerProfile, PlayerProfile, QWhereClause> {
  QueryBuilder<PlayerProfile, PlayerProfile, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterWhereClause> idBetween(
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

extension PlayerProfileQueryFilter
    on QueryBuilder<PlayerProfile, PlayerProfile, QFilterCondition> {
  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      bossesDefeatedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bossesDefeated',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      bossesDefeatedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bossesDefeated',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      bossesDefeatedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bossesDefeated',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      bossesDefeatedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bossesDefeated',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentWorld',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentWorld',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentWorld',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentWorld',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldDistanceEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentWorldDistance',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldDistanceGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentWorldDistance',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldDistanceLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentWorldDistance',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      currentWorldDistanceBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentWorldDistance',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      idGreaterThan(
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

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      saveVersionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'saveVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      saveVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'saveVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      saveVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'saveVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      saveVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'saveVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      totalEggsCollectedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalEggsCollected',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      totalEggsCollectedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalEggsCollected',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      totalEggsCollectedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalEggsCollected',
        value: value,
      ));
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterFilterCondition>
      totalEggsCollectedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalEggsCollected',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PlayerProfileQueryObject
    on QueryBuilder<PlayerProfile, PlayerProfile, QFilterCondition> {}

extension PlayerProfileQueryLinks
    on QueryBuilder<PlayerProfile, PlayerProfile, QFilterCondition> {}

extension PlayerProfileQuerySortBy
    on QueryBuilder<PlayerProfile, PlayerProfile, QSortBy> {
  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByBossesDefeated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bossesDefeated', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByBossesDefeatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bossesDefeated', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByCurrentWorld() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorld', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByCurrentWorldDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorld', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByCurrentWorldDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorldDistance', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByCurrentWorldDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorldDistance', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy> sortBySaveVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saveVersion', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortBySaveVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saveVersion', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByTotalEggsCollected() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEggsCollected', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      sortByTotalEggsCollectedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEggsCollected', Sort.desc);
    });
  }
}

extension PlayerProfileQuerySortThenBy
    on QueryBuilder<PlayerProfile, PlayerProfile, QSortThenBy> {
  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByBossesDefeated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bossesDefeated', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByBossesDefeatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bossesDefeated', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByCurrentWorld() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorld', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByCurrentWorldDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorld', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByCurrentWorldDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorldDistance', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByCurrentWorldDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentWorldDistance', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy> thenBySaveVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saveVersion', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenBySaveVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saveVersion', Sort.desc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByTotalEggsCollected() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEggsCollected', Sort.asc);
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QAfterSortBy>
      thenByTotalEggsCollectedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEggsCollected', Sort.desc);
    });
  }
}

extension PlayerProfileQueryWhereDistinct
    on QueryBuilder<PlayerProfile, PlayerProfile, QDistinct> {
  QueryBuilder<PlayerProfile, PlayerProfile, QDistinct>
      distinctByBossesDefeated() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bossesDefeated');
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QDistinct>
      distinctByCurrentWorld() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentWorld');
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QDistinct>
      distinctByCurrentWorldDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentWorldDistance');
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QDistinct>
      distinctBySaveVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'saveVersion');
    });
  }

  QueryBuilder<PlayerProfile, PlayerProfile, QDistinct>
      distinctByTotalEggsCollected() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalEggsCollected');
    });
  }
}

extension PlayerProfileQueryProperty
    on QueryBuilder<PlayerProfile, PlayerProfile, QQueryProperty> {
  QueryBuilder<PlayerProfile, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PlayerProfile, int, QQueryOperations> bossesDefeatedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bossesDefeated');
    });
  }

  QueryBuilder<PlayerProfile, int, QQueryOperations> currentWorldProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentWorld');
    });
  }

  QueryBuilder<PlayerProfile, int, QQueryOperations>
      currentWorldDistanceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentWorldDistance');
    });
  }

  QueryBuilder<PlayerProfile, int, QQueryOperations> saveVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'saveVersion');
    });
  }

  QueryBuilder<PlayerProfile, int, QQueryOperations>
      totalEggsCollectedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalEggsCollected');
    });
  }
}
