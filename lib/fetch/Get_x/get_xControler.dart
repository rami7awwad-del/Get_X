import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_task/core/models.dart';

class NoteController extends GetxController {
 
  RxList<Note> notes = <Note>[].obs;

 final textAddcontroler =  TextEditingController();

  void addNote(Note newNote) {
    notes.add(newNote);
   
  }

  
  void deleteNote(int index) {
    notes.removeAt(index);
    
  }
  
   void toggleFavorite(int index) {
   
    notes[index].isFavorit = !notes[index].isFavorit;
    
    notes.refresh(); 
  }
}
