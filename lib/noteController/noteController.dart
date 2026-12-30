import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notepad/modelClass/modelClass.dart';
class NoteController extends GetxController{
List<NoteMode> notes =[];
addnot(String title, String note,String date){
  notes.add(NoteMode(title, note, date));
  update();
}
deletenot(int index){
  notes.removeAt(index);
  update();
}
updateNote(int index, NoteMode value){
  notes[index]=value;
  update();
}
}