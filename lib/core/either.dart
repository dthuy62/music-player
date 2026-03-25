// ─── Unit type ───────────────────────────────────────────
final class Unit {
  const Unit._();
  @override
  String toString() => 'unit';
}

const unit = Unit._();

// ─── Either ──────────────────────────────────────────────
sealed class Either<L, R> {
  const Either();

  T fold<T>(T Function(L) left, T Function(R) right);

  R? getOrNull() => fold((l) => null, (r) => r);
  bool get isRight => fold((_) => false, (_) => true);
  bool get isLeft => !isRight;
}

class Right<L, R> extends Either<L, R> {
  const Right(this.value);
  final R value;
  @override
  T fold<T>(T Function(L) left, T Function(R) right) => right(value);
}

class Left<L, R> extends Either<L, R> {
  const Left(this.value);
  final L value;
  @override
  T fold<T>(T Function(L) left, T Function(R) right) => left(value);
}
