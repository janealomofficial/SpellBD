import '../models/credit_ledger_entry.dart';

abstract class CreditRepository {
  /// Gets current credit balance.
  Future<int> getBalance();

  /// Gets all ledger entries sorted newest first.
  Future<List<CreditLedgerEntry>> getLedgerHistory();

  /// Adds an entry to ledger and updates balance atomically.
  /// Throws an exception if spending exceeds available balance.
  /// Caps balance at maxBalance.
  Future<int> addTransaction({
    required int delta,
    required String type,
    required String refId,
  });

  /// Checks if a reward has already been granted for [refId] (e.g. for a hard word).
  Future<bool> hasRewardBeenGranted(String refId);
}
