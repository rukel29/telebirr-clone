import 'dart:math';
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/user.dart';

class MockService extends ChangeNotifier {
  UserModel _user = UserModel(fullName: 'Abenezer Tadesse', phone: '0987083605', balance: 15750.50, pin: '123005');

  final List<Transaction> _transactions = [
    Transaction(id: '1', type: 'receive', title: 'Money Received', subtitle: 'From: Chala Tadesse', amount: 500.00, date: DateTime.now().subtract(const Duration(hours: 2)), status: 'success', recipientPhone: '0922334455', reference: 'RCV11A22BB'),
    Transaction(id: '2', type: 'send', title: 'Money Sent', subtitle: 'To: Fatuma Ahmed', amount: 200.00, date: DateTime.now().subtract(const Duration(hours: 5)), status: 'success', recipientPhone: '0933445566', reference: 'DEL68A62LY'),
    Transaction(id: '3', type: 'bill', title: 'Electric Bill', subtitle: 'EEU - Account: 123456', amount: 850.00, date: DateTime.now().subtract(const Duration(days: 1)), status: 'success', reference: 'BILL9X7Q2Z'),
    Transaction(id: '4', type: 'airtime', title: 'Airtime Top-Up', subtitle: 'Ethio Telecom - 0911234567', amount: 100.00, date: DateTime.now().subtract(const Duration(days: 1)), status: 'success', reference: 'AIR3K8M1PQ'),
    Transaction(id: '5', type: 'send', title: 'Money Sent', subtitle: 'To: Dawit Mekonnen', amount: 1500.00, date: DateTime.now().subtract(const Duration(days: 2)), status: 'success', recipientPhone: '0944556677', reference: 'DEL45T90WX'),
    Transaction(id: '6', type: 'deposit', title: 'Bank Deposit', subtitle: 'From: CBE - Account ****7890', amount: 5000.00, date: DateTime.now().subtract(const Duration(days: 3)), status: 'success', reference: 'DEP12C34DE'),
    Transaction(id: '7', type: 'bill', title: 'Water Bill', subtitle: 'AAWSA - Account: 789012', amount: 320.00, date: DateTime.now().subtract(const Duration(days: 4)), status: 'success', reference: 'BILL5F6G7H'),
    Transaction(id: '8', type: 'send', title: 'Money Sent', subtitle: 'To: Sara Bekele', amount: 750.00, date: DateTime.now().subtract(const Duration(days: 5)), status: 'pending', recipientPhone: '0955667788', reference: 'DEL78J90KL'),
  ];

  UserModel get user => _user;
  List<Transaction> get transactions => _transactions;

  static String generateReference() {
    const letters = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
    const digits = '0123456789';
    final r = Random();
    String pick(String s, int n) => List.generate(n, (_) => s[r.nextInt(s.length)]).join();
    return pick(letters, 3) + pick(digits, 2) + pick(letters, 1) + pick(digits, 2) + pick(letters, 2);
  }

  Transaction? sendMoney(String phone, double amount, String pin, {String name = ''}) {
    if (pin != _user.pin || amount <= 0 || amount > _user.balance) return null;
    _user = _user.copyWith(balance: _user.balance - amount);
    final displayTo = name.trim().isEmpty ? phone : name.trim();
    final tx = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: 'send',
      title: 'Money Sent',
      subtitle: 'To: $displayTo',
      amount: amount,
      date: DateTime.now(),
      status: 'success',
      recipientPhone: phone,
      reference: generateReference(),
    );
    _transactions.insert(0, tx);
    notifyListeners();
    return tx;
  }

  Transaction? payBill(String biller, String account, double amount, String pin) {
    if (pin != _user.pin || amount <= 0 || amount > _user.balance) return null;
    _user = _user.copyWith(balance: _user.balance - amount);
    final tx = Transaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: 'bill',
      title: '$biller Payment',
      subtitle: 'Account: $account',
      amount: amount,
      date: DateTime.now(),
      status: 'success',
      recipientPhone: account,
      reference: generateReference(),
    );
    _transactions.insert(0, tx);
    notifyListeners();
    return tx;
  }

  bool buyAirtime(String phone, double amount, String pin) {
    if (pin != _user.pin || amount <= 0 || amount > _user.balance) return false;
    _user = _user.copyWith(balance: _user.balance - amount);
    _transactions.insert(0, Transaction(id: DateTime.now().millisecondsSinceEpoch.toString(), type: 'airtime', title: 'Airtime Top-Up', subtitle: 'Ethio Telecom - $phone', amount: amount, date: DateTime.now(), status: 'success', reference: generateReference()));
    notifyListeners();
    return true;
  }

  void receiveMoney(String from, double amount) {
    _user = _user.copyWith(balance: _user.balance + amount);
    _transactions.insert(0, Transaction(id: DateTime.now().millisecondsSinceEpoch.toString(), type: 'receive', title: 'Money Received', subtitle: 'From: $from', amount: amount, date: DateTime.now(), status: 'success', reference: generateReference()));
    notifyListeners();
  }
}