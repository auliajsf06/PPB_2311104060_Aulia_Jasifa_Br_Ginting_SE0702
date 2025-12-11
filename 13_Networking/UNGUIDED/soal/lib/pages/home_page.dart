import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final NoteController noteController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Catatan Saya")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/add");
        },
        child: Icon(Icons.add),
      ),
      body: Obx(() {
        return ListView.builder(
          itemCount: noteController.notes.length,
          itemBuilder: (context, index) {
            final item = noteController.notes[index];
            return Card(
              margin: EdgeInsets.all(10),
              child: ListTile(
                title: Text(item["title"]!),
                subtitle: Text(item["desc"]!),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    noteController.deleteNote(index);
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
