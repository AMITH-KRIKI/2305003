import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/transactionModel.dart';

class Moneycontroller extends GetxController {
  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  RxString transactionType = "Expense".obs;

  RxInt availableBalance = 0.obs;
  RxInt incomeBalance = 0.obs;
  RxInt expenseBalance = 0.obs;

  RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  void addTransaction() {
    final int? amount = int.tryParse(amountController.text);

    if (amount == null || titleController.text.isEmpty) {
      print("Invalid input");
      return;
    }

    final newTransaction = TransactionModel(
      id: DateTime.now().toIso8601String(),
      amount: amount,
      title: titleController.text,
      transactionType: transactionType.value,
    );

    if (transactionType.value == "Expense") {
      expenseBalance.value += amount;
      availableBalance.value -= amount;
    } else {
      incomeBalance.value += amount;
      availableBalance.value += amount;
    }

    transactions.add(newTransaction);

    titleController.clear();
    noteController.clear();
    amountController.clear();

    print("---------- Transaction added ----------");
  }

  void printData() {
    print(transactions[0].title);
  }
}
