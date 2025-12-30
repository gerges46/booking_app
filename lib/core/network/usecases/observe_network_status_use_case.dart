import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../network_info.dart';

/// Use case to observe network connectivity status changes.
///
/// Exposes the underlying `NetworkInfo` status stream while keeping the
/// domain layer free from Flutter/UI concerns.
class ObserveNetworkStatusUseCase {
  const ObserveNetworkStatusUseCase();

  /// Returns a stream of connectivity changes wrapped in an [Either].
  ///
  /// The current implementation does not emit failures, but the signature
  /// stays consistent with other use cases for future extensibility.
  Either<Failure, Stream<bool>> call() {
    return Right(NetworkInfo.instance.onStatusChange);
  }
}


