import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Pricing information and tariff rates
class PricingRecord extends FirestoreRecord {
  PricingRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "pickup_fee" field.
  double? _pickupFee;
  double get pickupFee => _pickupFee ?? 0.0;
  bool hasPickupFee() => _pickupFee != null;

  // "per_minute_rate" field.
  double? _perMinuteRate;
  double get perMinuteRate => _perMinuteRate ?? 0.0;
  bool hasPerMinuteRate() => _perMinuteRate != null;

  // "per_km_rate" field.
  double? _perKmRate;
  double get perKmRate => _perKmRate ?? 0.0;
  bool hasPerKmRate() => _perKmRate != null;

  void _initializeFields() {
    _pickupFee = castToType<double>(snapshotData['pickup_fee']);
    _perMinuteRate = castToType<double>(snapshotData['per_minute_rate']);
    _perKmRate = castToType<double>(snapshotData['per_km_rate']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pricing');

  static Stream<PricingRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PricingRecord.fromSnapshot(s));

  static Future<PricingRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PricingRecord.fromSnapshot(s));

  static PricingRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PricingRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PricingRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PricingRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PricingRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PricingRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPricingRecordData({
  double? pickupFee,
  double? perMinuteRate,
  double? perKmRate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'pickup_fee': pickupFee,
      'per_minute_rate': perMinuteRate,
      'per_km_rate': perKmRate,
    }.withoutNulls,
  );

  return firestoreData;
}

class PricingRecordDocumentEquality implements Equality<PricingRecord> {
  const PricingRecordDocumentEquality();

  @override
  bool equals(PricingRecord? e1, PricingRecord? e2) {
    return e1?.pickupFee == e2?.pickupFee &&
        e1?.perMinuteRate == e2?.perMinuteRate &&
        e1?.perKmRate == e2?.perKmRate;
  }

  @override
  int hash(PricingRecord? e) =>
      const ListEquality().hash([e?.pickupFee, e?.perMinuteRate, e?.perKmRate]);

  @override
  bool isValidKey(Object? o) => o is PricingRecord;
}
