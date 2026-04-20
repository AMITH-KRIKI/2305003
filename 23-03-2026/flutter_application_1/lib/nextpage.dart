import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Nextpage extends StatelessWidget {
  const Nextpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueGrey,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  barrierDismissible: false,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text("Confirm"),
                      content: const Text("Proceed with this action?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text("Click for Alert Dialog"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                showCupertinoDialog<void>(
                  context: context,
                  builder: (BuildContext context) => CupertinoAlertDialog(
                    title: const Text("Alert"),
                    content: const Text("This is a Cupertino alert dialog."),
                    actions: [
                      CupertinoDialogAction(
                        child: const Text("No"),
                        onPressed: () => Navigator.pop(context),
                      ),
                      CupertinoDialogAction(
                        isDefaultAction: true,
                        child: const Text("Yes"),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Click for Cupertino Dialog"),
            ),

            const SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text("Name")),
                  DataColumn(label: Text("Age"), numeric: true),
                  DataColumn(label: Text("Role")),
                ],
                rows: const [
                  DataRow(
                    cells: [
                      DataCell(Text("John")),
                      DataCell(Text("24")),
                      DataCell(Text("Developer")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("Sarah")),
                      DataCell(Text("30")),
                      DataCell(Text("Manager")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("Bill")),
                      DataCell(Text("38")),
                      DataCell(Text("CEO")),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
