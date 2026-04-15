import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/mock_discovery_repository.dart';
import '../domain/repositories/discovery_repository.dart';

final discoveryRepositoryProvider = Provider<DiscoveryRepository>((ref) {
  return MockDiscoveryRepository();
});
