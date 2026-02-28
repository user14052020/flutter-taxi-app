import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TripRecord extends FirestoreRecord {
  TripRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "passengerid" field.
  String? _passengerid;
  String get passengerid => _passengerid ?? '';
  bool hasPassengerid() => _passengerid != null;

  // "driverid" field.
  String? _driverid;
  String get driverid => _driverid ?? '';
  bool hasDriverid() => _driverid != null;

  // "pickupadress" field.
  String? _pickupadress;
  String get pickupadress => _pickupadress ?? '';
  bool hasPickupadress() => _pickupadress != null;

  // "destinationadress" field.
  String? _destinationadress;
  String get destinationadress => _destinationadress ?? '';
  bool hasDestinationadress() => _destinationadress != null;

  // "pickupLatitude" field.
  double? _pickupLatitude;
  double get pickupLatitude => _pickupLatitude ?? 0.0;
  bool hasPickupLatitude() => _pickupLatitude != null;

  // "pickupLongitude" field.
  double? _pickupLongitude;
  double get pickupLongitude => _pickupLongitude ?? 0.0;
  bool hasPickupLongitude() => _pickupLongitude != null;

  // "destinationLatitude" field.
  double? _destinationLatitude;
  double get destinationLatitude => _destinationLatitude ?? 0.0;
  bool hasDestinationLatitude() => _destinationLatitude != null;

  // "destinationLongitude" field.
  double? _destinationLongitude;
  double get destinationLongitude => _destinationLongitude ?? 0.0;
  bool hasDestinationLongitude() => _destinationLongitude != null;

  // "distance" field.
  double? _distance;
  double get distance => _distance ?? 0.0;
  bool hasDistance() => _distance != null;

  // "cost" field.
  double? _cost;
  double get cost => _cost ?? 0.0;
  bool hasCost() => _cost != null;

  // "accepted" field.
  bool? _accepted;
  bool get accepted => _accepted ?? false;
  bool hasAccepted() => _accepted != null;

  // "started" field.
  bool? _started;
  bool get started => _started ?? false;
  bool hasStarted() => _started != null;

  // "canceled" field.
  bool? _canceled;
  bool get canceled => _canceled ?? false;
  bool hasCanceled() => _canceled != null;

  // "arrived" field.
  bool? _arrived;
  bool get arrived => _arrived ?? false;
  bool hasArrived() => _arrived != null;

  // "reachedDestination" field.
  bool? _reachedDestination;
  bool get reachedDestination => _reachedDestination ?? false;
  bool hasReachedDestination() => _reachedDestination != null;

  // "tripCompleted" field.
  bool? _tripCompleted;
  bool get tripCompleted => _tripCompleted ?? false;
  bool hasTripCompleted() => _tripCompleted != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "acceptedAt" field.
  DateTime? _acceptedAt;
  DateTime? get acceptedAt => _acceptedAt;
  bool hasAcceptedAt() => _acceptedAt != null;

  // "startedAt" field.
  DateTime? _startedAt;
  DateTime? get startedAt => _startedAt;
  bool hasStartedAt() => _startedAt != null;

  // "arrivedAt" field.
  DateTime? _arrivedAt;
  DateTime? get arrivedAt => _arrivedAt;
  bool hasArrivedAt() => _arrivedAt != null;

  // "reachedDestinationAt" field.
  DateTime? _reachedDestinationAt;
  DateTime? get reachedDestinationAt => _reachedDestinationAt;
  bool hasReachedDestinationAt() => _reachedDestinationAt != null;

  // "completedAt" field.
  DateTime? _completedAt;
  DateTime? get completedAt => _completedAt;
  bool hasCompletedAt() => _completedAt != null;

  // "canceledAt" field.
  DateTime? _canceledAt;
  DateTime? get canceledAt => _canceledAt;
  bool hasCanceledAt() => _canceledAt != null;

  void _initializeFields() {
    _id = snapshotData['id'] as String?;
    _passengerid = snapshotData['passengerid'] as String?;
    _driverid = snapshotData['driverid'] as String?;
    _pickupadress = snapshotData['pickupadress'] as String?;
    _destinationadress = snapshotData['destinationadress'] as String?;
    _pickupLatitude = castToType<double>(snapshotData['pickupLatitude']);
    _pickupLongitude = castToType<double>(snapshotData['pickupLongitude']);
    _destinationLatitude =
        castToType<double>(snapshotData['destinationLatitude']);
    _destinationLongitude =
        castToType<double>(snapshotData['destinationLongitude']);
    _distance = castToType<double>(snapshotData['distance']);
    _cost = castToType<double>(snapshotData['cost']);
    _accepted = snapshotData['accepted'] as bool?;
    _started = snapshotData['started'] as bool?;
    _canceled = snapshotData['canceled'] as bool?;
    _arrived = snapshotData['arrived'] as bool?;
    _reachedDestination = snapshotData['reachedDestination'] as bool?;
    _tripCompleted = snapshotData['tripCompleted'] as bool?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _acceptedAt = snapshotData['acceptedAt'] as DateTime?;
    _startedAt = snapshotData['startedAt'] as DateTime?;
    _arrivedAt = snapshotData['arrivedAt'] as DateTime?;
    _reachedDestinationAt = snapshotData['reachedDestinationAt'] as DateTime?;
    _completedAt = snapshotData['completedAt'] as DateTime?;
    _canceledAt = snapshotData['canceledAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('trip');

  static Stream<TripRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TripRecord.fromSnapshot(s));

  static Future<TripRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TripRecord.fromSnapshot(s));

  static TripRecord fromSnapshot(DocumentSnapshot snapshot) => TripRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TripRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TripRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TripRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TripRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTripRecordData({
  String? id,
  String? passengerid,
  String? driverid,
  String? pickupadress,
  String? destinationadress,
  double? pickupLatitude,
  double? pickupLongitude,
  double? destinationLatitude,
  double? destinationLongitude,
  double? distance,
  double? cost,
  bool? accepted,
  bool? started,
  bool? canceled,
  bool? arrived,
  bool? reachedDestination,
  bool? tripCompleted,
  DateTime? createdAt,
  DateTime? acceptedAt,
  DateTime? startedAt,
  DateTime? arrivedAt,
  DateTime? reachedDestinationAt,
  DateTime? completedAt,
  DateTime? canceledAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'id': id,
      'passengerid': passengerid,
      'driverid': driverid,
      'pickupadress': pickupadress,
      'destinationadress': destinationadress,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'destinationLatitude': destinationLatitude,
      'destinationLongitude': destinationLongitude,
      'distance': distance,
      'cost': cost,
      'accepted': accepted,
      'started': started,
      'canceled': canceled,
      'arrived': arrived,
      'reachedDestination': reachedDestination,
      'tripCompleted': tripCompleted,
      'createdAt': createdAt,
      'acceptedAt': acceptedAt,
      'startedAt': startedAt,
      'arrivedAt': arrivedAt,
      'reachedDestinationAt': reachedDestinationAt,
      'completedAt': completedAt,
      'canceledAt': canceledAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class TripRecordDocumentEquality implements Equality<TripRecord> {
  const TripRecordDocumentEquality();

  @override
  bool equals(TripRecord? e1, TripRecord? e2) {
    return e1?.id == e2?.id &&
        e1?.passengerid == e2?.passengerid &&
        e1?.driverid == e2?.driverid &&
        e1?.pickupadress == e2?.pickupadress &&
        e1?.destinationadress == e2?.destinationadress &&
        e1?.pickupLatitude == e2?.pickupLatitude &&
        e1?.pickupLongitude == e2?.pickupLongitude &&
        e1?.destinationLatitude == e2?.destinationLatitude &&
        e1?.destinationLongitude == e2?.destinationLongitude &&
        e1?.distance == e2?.distance &&
        e1?.cost == e2?.cost &&
        e1?.accepted == e2?.accepted &&
        e1?.started == e2?.started &&
        e1?.canceled == e2?.canceled &&
        e1?.arrived == e2?.arrived &&
        e1?.reachedDestination == e2?.reachedDestination &&
        e1?.tripCompleted == e2?.tripCompleted &&
        e1?.createdAt == e2?.createdAt &&
        e1?.acceptedAt == e2?.acceptedAt &&
        e1?.startedAt == e2?.startedAt &&
        e1?.arrivedAt == e2?.arrivedAt &&
        e1?.reachedDestinationAt == e2?.reachedDestinationAt &&
        e1?.completedAt == e2?.completedAt &&
        e1?.canceledAt == e2?.canceledAt;
  }

  @override
  int hash(TripRecord? e) => const ListEquality().hash([
        e?.id,
        e?.passengerid,
        e?.driverid,
        e?.pickupadress,
        e?.destinationadress,
        e?.pickupLatitude,
        e?.pickupLongitude,
        e?.destinationLatitude,
        e?.destinationLongitude,
        e?.distance,
        e?.cost,
        e?.accepted,
        e?.started,
        e?.canceled,
        e?.arrived,
        e?.reachedDestination,
        e?.tripCompleted,
        e?.createdAt,
        e?.acceptedAt,
        e?.startedAt,
        e?.arrivedAt,
        e?.reachedDestinationAt,
        e?.completedAt,
        e?.canceledAt
      ]);

  @override
  bool isValidKey(Object? o) => o is TripRecord;
}
