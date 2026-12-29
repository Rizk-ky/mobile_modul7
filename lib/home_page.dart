import 'package:flutter/material.dart';
import 'package:modul_7/detail_page.dart';
import 'package:modul_7/edit_page.dart';
import 'package:modul_7/tech_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TechModel> dataTech = [
    TechModel(
      name: 'Flutter',
      platform: 'Cross-Platform',
      lang: 'Dart',
      time: DateTime(2024, 1, 1),
      color: Colors.blue.toARGB32(),
    ),
    TechModel(
      name: 'Kotlin Multiplatform',
      platform: 'Mobile',
      lang: 'Kotlin',
      time: DateTime(2024, 2, 1),
      color: Colors.deepPurple.toARGB32(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('Daftar Teknologi'),
      ),
      body: dataTech.isEmpty
          ? const Center(child: Text('Belum ada data'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: dataTech.length,
              itemBuilder: (context, index) {
                final TechModel item = dataTech[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(techModel: item),
                        ),
                      );
                    },
                    onLongPress: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditPage(
                            techModel: item,
                            onSave: (updatedTech) {
                              setState(() {
                                dataTech[index] = updatedTech;
                              });
                            },
                          ),
                        ),
                      );
                    },
                    onDoubleTap: () {
                      final deletedName = item.name ?? '';
                      setState(() {
                        dataTech.removeAt(index);
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Data '$deletedName' sudah dihapus"),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(item.color ?? Colors.blue.toARGB32()),
                      ),
                      title: Text(item.name ?? ''),
                      subtitle: Text('Platform ${item.platform ?? ''}'),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          _showAddFormDialog(context);
        },
      ),
    );
  }

  void _showAddFormDialog(BuildContext context) {
    final nameController = TextEditingController();
    final platformController = TextEditingController();
    final langController = TextEditingController();

    DateTime? selectedDate;
    int? selectedColors;

    final List<Color> listWarna = [
      Colors.red,
      Colors.deepPurple,
      Colors.blue,
      Colors.green,
      Colors.greenAccent,
      Colors.black,
      Colors.white,
      Colors.indigo,
    ];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Add New Tech',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(hintText: 'Tech Name'),
                    ),
                    TextField(
                      controller: platformController,
                      decoration: const InputDecoration(hintText: 'Platform'),
                    ),
                    TextField(
                      controller: langController,
                      decoration: const InputDecoration(hintText: 'Lang'),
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
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );

                            if (picked != null) {
                              setDialogState(() {
                                selectedDate = picked;
                              });
                            }
                          },
                          child: const Text('Select Date'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<Color>(
                      hint: const Text('Choose Color'),
                      items: listWarna.map((Color color) {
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
                        setDialogState(() {
                          selectedColors = color?.toARGB32();
                        });
                      },
                    ),
                    const SizedBox(height: 16),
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

                            setState(() {
                              dataTech.add(
                                TechModel(
                                  name: nameController.text.trim(),
                                  platform: platformController.text.trim(),
                                  lang: langController.text.trim(),
                                  time: selectedDate,
                                  color: selectedColors,
                                ),
                              );
                            });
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
          },
        );
      },
    );
  }
}
