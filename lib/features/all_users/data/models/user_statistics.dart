
/// Enhanced data class for user statistics (now includes owned items)
class UserStatistics {
  final int totalDebitItems;
  final int totalOwnedItems;
  final double totalDebitMoney;
  final double totalMoneyOwed;
  final double totalOwnedMoney;
  final Map<String, int> debitStatusCount;
  final Map<String, double> debitStatusTotal;
  final Map<String, int> ownedStatusCount;
  final Map<String, double> ownedStatusTotal;

  const UserStatistics({
    required this.totalDebitItems,
    required this.totalOwnedItems,
    required this.totalDebitMoney,
    required this.totalMoneyOwed,
    required this.totalOwnedMoney,
    required this.debitStatusCount,
    required this.debitStatusTotal,
    required this.ownedStatusCount,
    required this.ownedStatusTotal,
  });

  // Legacy constructor for backward compatibility
  UserStatistics.legacy({
    required int totalItems,
    required double totalMoney,
    required double totalOwed,
    required Map<String, int> statusCount,
    required Map<String, double> statusTotal,
  }) : this(
    totalDebitItems: totalItems,
    totalOwnedItems: 0,
    totalDebitMoney: totalMoney,
    totalMoneyOwed: totalOwed,
    totalOwnedMoney: 0.0,
    debitStatusCount: statusCount,
    debitStatusTotal: statusTotal,
    ownedStatusCount: {},
    ownedStatusTotal: {},
  );

  Map<String, dynamic> toMap() {
    return {
      'totalDebitItems': totalDebitItems,
      'totalOwnedItems': totalOwnedItems,
      'totalDebitMoney': totalDebitMoney,
      'totalMoneyOwed': totalMoneyOwed,
      'totalOwnedMoney': totalOwnedMoney,
      'debitStatusCount': debitStatusCount,
      'debitStatusTotal': debitStatusTotal,
      'ownedStatusCount': ownedStatusCount,
      'ownedStatusTotal': ownedStatusTotal,
    };
  }

  @override
  String toString() {
    return 'UserStatistics(debitItems: $totalDebitItems, ownedItems: $totalOwnedItems, debitMoney: $totalDebitMoney, owed: $totalMoneyOwed, owned: $totalOwnedMoney)';
  }


/*
  /// Get comprehensive user statistics (enhanced with owned items)
  Future<UserStatistics> getUserStatistics(String userId) async {
    try {
      _validateUserId(userId);

      final debitItemsSnapshot = await _debitItemsRef(userId).get();
      final ownedItemsSnapshot = await _ownedItemsRef(userId).get();
      final debitDocs = debitItemsSnapshot.docs;
      final ownedDocs = ownedItemsSnapshot.docs;

      final debitStatusCount = <String, int>{};
      final debitStatusTotal = <String, double>{};
      final ownedStatusCount = <String, int>{};
      final ownedStatusTotal = <String, double>{};
      
      final debitTotals = _calculateTotals(debitDocs);
      final ownedTotals = _calculateOwnedTotals(ownedDocs);

      // Process debit items
      for (final doc in debitDocs) {
        final data = doc.data() as Map<String, dynamic>;
        final status = (data[_statusField] ?? 'unknown').toString().toLowerCase();
        final money = (data[_recordMoneyValueField] ?? 0.0).toDouble();

        debitStatusCount[status] = (debitStatusCount[status] ?? 0) + 1;
        debitStatusTotal[status] = (debitStatusTotal[status] ?? 0.0) + money;
      }

      // Process owned items
      for (final doc in ownedDocs) {
        final data = doc.data() as Map<String, dynamic>;
        final status = (data[_statusField] ?? 'unknown').toString().toLowerCase();
        final money = (data[recordMoneyValueField] ?? 0.0).toDouble();

        ownedStatusCount[status] = (ownedStatusCount[status] ?? 0) + 1;
        ownedStatusTotal[status] = (ownedStatusTotal[status] ?? 0.0) + money;
      }

      return UserStatistics(
        totalDebitItems: debitDocs.length,
        totalOwnedItems: ownedDocs.length,
        totalDebitMoney: debitTotals.totalMoney,
        totalMoneyOwed: debitTotals.totalOwed,
        totalOwnedMoney: ownedTotals.totalMoney,
        debitStatusCount: debitStatusCount,
        debitStatusTotal: debitStatusTotal,
        ownedStatusCount: ownedStatusCount,
        ownedStatusTotal: ownedStatusTotal,
      );
    } catch (e) {
      throw FirebaseFailure.fromException(
        Exception('Failed to get user statistics: $e'),
      );
    }
  }
  */
}