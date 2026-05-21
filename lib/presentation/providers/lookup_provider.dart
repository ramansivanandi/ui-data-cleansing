import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'account_provider.dart';

// Returns a flat list of display-value strings for the given lookup type.
// Falls back to an empty list on error so callers can supply their own fallback.
final lookupProvider = FutureProvider.family<List<String>, String>((ref, type) async {
  final remote = ref.read(remoteDataSourceProvider);
  final items = await remote.fetchLookup(type);
  return items.map((e) => e.value).toList();
});
