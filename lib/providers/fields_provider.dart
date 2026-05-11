import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/field_model.dart';
import '../services/field_repository.dart';
import 'auth_provider.dart';

final farmerFieldsProvider = FutureProvider<List<FieldModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];
  return FieldRepository.fetchAll(user['id'] as String);
});
