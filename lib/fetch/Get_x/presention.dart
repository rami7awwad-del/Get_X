import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:my_task/core/models.dart';
import 'package:my_task/fetch/Get_x/get_xControler.dart';

class NotePage extends StatelessWidget {
  const NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetX<NoteController>(
         init: NoteController(),
        builder: (controller) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) => Container(
                  height: 100,
                  decoration: BoxDecoration(),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.favorite_border),
                        onPressed: () => controller.toggleFavorite(index),
                      ),

                      Expanded(child: Text(controller.notes[index].title)),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => controller.deleteNote(index),
                      ),
                    ],
                  ),
                ),
                itemCount: controller.notes.length,
              ),
            ),

            TextField(
              controller: controller.textAddcontroler,
              onSubmitted: (value) => controller.addNote(Note(title: value)),
              decoration: const InputDecoration(
                hintText: 'Enter...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
