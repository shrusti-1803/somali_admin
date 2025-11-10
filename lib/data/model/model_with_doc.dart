import 'package:cloud_firestore/cloud_firestore.dart';

class ModelWithDoc<T> {
  final DocumentSnapshot? lastDoc;
  final T items;

  ModelWithDoc({required this.lastDoc, required this.items});
}
