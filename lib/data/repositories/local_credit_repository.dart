import 'dart:math';
import '../../core/config/app_config.dart';
import '../../domain/models/credit_ledger_entry.dart';
import '../../domain/repositories/credit_repository.dart';
import '../database/app_database.dart';

class LocalCreditRepository implements CreditRepository {
  final AppDatabase db;

  LocalCreditRepository({required this.db});

  @override
  Future<int> getBalance() async {
    final uId = await db.getActiveUserId() ?? 'local-learner-001';
    return db.getCreditBalance(userId: uId);
  }

  @override
  Future<List<CreditLedgerEntry>> getLedgerHistory() async {
    final uId = await db.getActiveUserId() ?? 'local-learner-001';
    return db.getCreditLedger(userId: uId);
  }

  @override
  Future<int> addTransaction({
    required int delta,
    required String type,
    required String refId,
  }) async {
    final uId = await db.getActiveUserId() ?? 'local-learner-001';
    final currentBalance = await db.getCreditBalance(userId: uId);

    if (delta < 0 && (currentBalance + delta) < 0) {
      throw StateError('Insufficient credits: balance is $currentBalance, required ${delta.abs()}');
    }

    // Cap the balance at maxBalance (reads from DB app_config or fallback AppConfig.maxBalance)
    final maxBalanceStr = await db.getAppConfigValue('maxBalance');
    final maxAllowedBalance = int.tryParse(maxBalanceStr ?? '') ?? AppConfig.maxBalance;

    int newBalance = currentBalance + delta;
    if (newBalance > maxAllowedBalance) {
      newBalance = maxAllowedBalance;
    }
    newBalance = max(0, newBalance);

    final now = DateTime.now();

    await db.transaction(() async {
      await db.setCreditBalance(newBalance, userId: uId);
      await db.insertCreditLedgerEntry(
        delta: delta,
        type: type,
        refId: refId,
        balanceAfter: newBalance,
        at: now,
        userId: uId,
      );
    });

    return newBalance;
  }

  @override
  Future<bool> hasRewardBeenGranted(String refId) async {
    final uId = await db.getActiveUserId() ?? 'local-learner-001';
    return db.hasCreditRewardBeenGranted(refId, userId: uId);
  }
}
