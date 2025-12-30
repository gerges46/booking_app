/// Core failure type used across use cases.
///
/// The current codebase represents failures as localized `String` messages
/// returned from repositories. To avoid breaking existing behavior while
/// still following the `Either<Failure, Result>` convention, we use a
/// simple typedef alias here.
///
/// This keeps the domain layer free from Flutter/UI imports and allows
/// future extension to richer failure models without changing all
/// existing call sites at once.
typedef Failure = String;


