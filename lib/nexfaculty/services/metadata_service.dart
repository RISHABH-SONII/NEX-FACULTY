import 'dart:convert';
import 'package:flutter/services.dart';

class MetadataService {
  Future<Map<String, List<String>>> fetchMetadata() async {
    final String raw = await rootBundle.loadString('assets/data/NexFaculty/metadata.json');
    final Map<String, dynamic> decoded = json.decode(raw);
    return decoded.map((key, value) => MapEntry(key, List<String>.from(value as List)));
  }
}
