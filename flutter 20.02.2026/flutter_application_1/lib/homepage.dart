import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    RxString name = "".obs;
    RxString selectedName = "".obs;
    RxDouble slided_value = 0.0.obs;

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Interactive UI App",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                fillColor: Colors.white,
                filled: true,
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderSide: BorderSide.none),
                hintText: "Search here......",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                print(nameController.text);
                name.value = nameController.text;
              },
              child: const Text("Print Name"),
            ),

            const SizedBox(height: 20),

            Obx(() => Text(name.value)),

            const SizedBox(height: 20),

            DropdownButton<String>(
              hint: const Text("Select Name"),
              value: selectedName.value.isEmpty ? null : selectedName.value,
              items: const [
                DropdownMenuItem(value: "Nitish", child: Text("Nitish Kumar")),
                DropdownMenuItem(value: "Amith", child: Text("Amith kris")),
                DropdownMenuItem(value: "Kiran", child: Text("Kiran Raj")),
                DropdownMenuItem(value: "Tom", child: Text("Tom D sa")),
              ],
              onChanged: (value) {
                selectedName.value = value ?? "";
              },
            ),

            SizedBox(height: 20),

            Obx(() => Text("Selected: ${selectedName.value}")),

            SizedBox(height: 10),

            Obx(
              () => Slider(
                value: slided_value.value,
                onChanged: (new_value) {
                  slided_value.value = new_value;
                  print("Slided value ${slided_value.value}");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
