/// Priority levels for tasks.
enum PriorityEnums {
  low('LOW'),
  medium('MEDIUM'),
  high('HIGH');

  const PriorityEnums(this.value);
  final String value;

  static PriorityEnums fromString(String value) {
    return PriorityEnums.values.firstWhere(
      (PriorityEnums e) => e.value == value,
      orElse: () => PriorityEnums.low,
    );
  }
}
