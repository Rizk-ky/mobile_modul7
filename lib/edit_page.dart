import 'package:flutter/material.dart';
import 'package:modul_7/tech_model.dart';

class EditPage extends StatefulWidget {
  final TechModel techModel;
  final void Function(TechModel) onSave;

  const EditPage({
    super.key,
    required this.techModel,
    required this.onSave,
  });

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final nameController = TextEditingController();
  final platformController = TextEditingController();
  final langController = TextEditingController();

  DateTime? selectedDate;
  int? selectedColors;

  final List<Color> _listWarna = [
    Colors.red,
    Colors.deepPurple,
    Colors.blue,
    Colors.green,
    Colors.greenAccent,
    Colors.black,
    Colors.white,
    Colors.indigo,
  ];

  @override
  void initState() {
    super.initState();

    nameController.text = widget.techModel.name ?? '';
    platformController.text = widget.techModel.platform ?? '';
    langController.text = widget.techModel.lang ?? '';

    selectedDate = widget.techModel.time;
    selectedColors = widget.techModel.color;
  }

  @override
  void dispose() {
    nameController.dispose();
    platformController.dispose();
    langController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color? currentColor = _listWarna.cast<Color?>().firstWhere(
          (c) => c?.toARGB32() == selectedColors,
          orElse: () => null,
        );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text('Edit ${widget.techModel.name ?? ''}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Tech Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: platformController,
              decoration: const InputDecoration(labelText: 'Platform'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: langController,
              decoration: const InputDecoration(labelText: 'Lang'),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate == null
                      ? 'No date selected'
                      : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                ),
                OutlinedButton(
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );

                    if (picked != null) {
                      setState(() {
                        selectedDate = picked;
                      });
                    }
                  },
                  child: const Text('Select Date'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Color>(
              initialValue: currentColor,
              hint: const Text('Choose Color'),
              items: _listWarna.map((Color color) {
                return DropdownMenuItem<Color>(
                  value: color,
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: color,
                          border: Border.all(color: Colors.black26),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (color) {
                setState(() {
                  selectedColors = color?.toARGB32();
                });
              },
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty ||
                        langController.text.trim().isEmpty ||
                        platformController.text.trim().isEmpty ||
                        selectedColors == null ||
                        selectedDate == null) {
                      return;
                    }

                    widget.onSave(
                      TechModel(
                        name: nameController.text.trim(),
                        platform: platformController.text.trim(),
                        lang: langController.text.trim(),
                        time: selectedDate,
                        color: selectedColors,
                      ),
                    );

                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
