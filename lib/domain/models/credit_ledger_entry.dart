class CreditLedgerEntry {
  final int? id;
  final int delta;
  final String type;
  final String refId;
  final int balanceAfter;
  final DateTime at;

  const CreditLedgerEntry({
    this.id,
    required this.delta,
    required this.type,
    required this.refId,
    required this.balanceAfter,
    required this.at,
  });
}
