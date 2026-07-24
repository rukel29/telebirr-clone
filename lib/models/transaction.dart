class Transaction {
  final String id;
  final String type;
  final String title;
  final String subtitle;
  final double amount;
  final DateTime date;
  final String status;
  final String recipientPhone;
  final String? reference;

  Transaction({
    required this.id, required this.type, required this.title, required this.subtitle,
    required this.amount, required this.date, required this.status,
    this.recipientPhone = '', this.reference,
  });

  bool get isCredit => type == 'receive' || type == 'deposit';

  String get formattedAmount {
    final sign = isCredit ? '+' : '-';
    return '$sign ${amount.toStringAsFixed(2)}';
  }

  String get formattedDate {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(date.day)}/${two(date.month)}/${date.year} ${two(date.hour)}:${two(date.minute)}';
  }

  String get formattedDateTime {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${date.year}/${two(date.month)}/${two(date.day)} ${two(date.hour)}:${two(date.minute)}:${two(date.second)}';
  }
}