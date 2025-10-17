import 'package:cloud_firestore/cloud_firestore.dart';
class Country {

  final String documentId;
  final String name;

  Country ({

    required this.documentId,
    required this.name,
});


  factory Country.fromDocumentSnapshot(DocumentSnapshot doc) {

    return Country(
        documentId: doc.id,
        name: doc['name']  ?? 'Unknown',
    );

  }
}




