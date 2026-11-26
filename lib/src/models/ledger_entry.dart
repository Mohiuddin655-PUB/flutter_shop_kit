import '../../keys/ledger_keys.dart';

/// One movement of the balance in the ledger: a [debit] (a spend) or a credit (a pack, a refund), for its [reason] and
/// [ref], by [amount] (negative for a debit), at the server's time [at] (null while it is on its way), written by the
/// app or the server ([source]), in its [currency] (null for points); an exchange says what it [gave].
class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.debit,
    required this.reason,
    required this.ref,
    required this.amount,
    this.at,
    required this.source,
    this.currency,
    this.gave,
  });

  /// Entry [id] from its stored [data]; [timeOf] reads a stored date.
  factory LedgerEntry.from(String id, Map<String, dynamic> data, DateTime? Function(Object? value) timeOf) {
    String text(String key) => data[key] is String ? data[key] as String : '';
    final amount = data[LedgerKeys.amount];
    return LedgerEntry(
      id: id,
      debit: data[LedgerKeys.kind] == LedgerKeys.debit,
      reason: text(LedgerKeys.reason),
      ref: text(LedgerKeys.ref),
      amount: amount is num ? amount.toInt() : 0,
      at: timeOf(data[LedgerKeys.at]),
      source: text(LedgerKeys.source),
      currency: data[LedgerKeys.currency] is String ? data[LedgerKeys.currency] as String : null,
      gave: data[LedgerKeys.gave] is num ? (data[LedgerKeys.gave] as num).toInt() : null,
    );
  }

  final String id;
  final bool debit;
  final String reason, ref, source;
  final int amount;
  final DateTime? at;
  final String? currency;
  final int? gave;
}
