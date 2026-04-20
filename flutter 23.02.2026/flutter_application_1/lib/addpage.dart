import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/moneyController.dart';

class Addpage extends StatelessWidget {
  Addpage({super.key});

  final Moneycontroller moneycontroller = Get.put(Moneycontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add New")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            /// AVAILABLE BALANCE
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Obx(() {
                    return Text(
                      "Balance: ${moneycontroller.availableBalance.value}",
                      style: const TextStyle(fontSize: 18),
                    );
                  }),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// TITLE
            TextField(
              controller: moneycontroller.titleController,
              decoration: InputDecoration(
                hintText: "Title",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// AMOUNT
            TextField(
              controller: moneycontroller.amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Amount",
                prefixIcon: const Icon(Icons.money),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// TRANSACTION TYPE
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Obx(() {
                return DropdownButton(
                  value: moneycontroller.transactionType.value,
                  underline: const SizedBox(),
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(value: "Income", child: Text("Income")),
                    DropdownMenuItem(value: "Expense", child: Text("Expense")),
                  ],
                  onChanged: (value) {
                    moneycontroller.transactionType.value = value!;
                  },
                );
              }),
            ),

            const SizedBox(height: 20),

            /// NOTE
            TextField(
              controller: moneycontroller.noteController,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.note),
                filled: true,
                fillColor: Colors.white,
                hintText: "Note",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// ADD BUTTON
            ElevatedButton(
              onPressed: () {
                moneycontroller.addTransaction();
              },
              child: const Text("Add Transactions"),
            ),
          ],
        ),
      ),
    );
  }
}
