import 'registered_status.dart';

class CheckedDomain implements Comparable<CheckedDomain> {
  const CheckedDomain(
    this.name,
    this.tld, {
    required this.registeredStatus,
  });

  final String name;
  final String tld;
  final RegisteredStatus registeredStatus;

  String get domain => '$name.$tld';

  bool get unknown => registeredStatus == RegisteredStatus.unknown;
  bool get available => registeredStatus == RegisteredStatus.available;
  bool get taken => registeredStatus == RegisteredStatus.taken;

  @override
  int compareTo(CheckedDomain other) {
    final byStatus = registeredStatus.index.compareTo(
      other.registeredStatus.index,
    );
    if (byStatus != 0) {
      return byStatus;
    }

    final byName = name.compareTo(other.name);
    return byName != 0 ? byName : tld.compareTo(other.tld);
  }

  @override
  bool operator ==(Object other) =>
      other is CheckedDomain &&
      other.name == name &&
      other.tld == tld &&
      other.registeredStatus == registeredStatus;

  @override
  int get hashCode => Object.hashAll([name, tld, registeredStatus]);

  @override
  String toString() => '$domain ${registeredStatus.name}';
}
