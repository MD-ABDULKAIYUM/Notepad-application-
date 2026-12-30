import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notepad/modelClass/modelClass.dart';
import 'package:notepad/noteController/noteController.dart';
import 'package:notepad/note_show_screen.dart';
class NodeScreen extends StatefulWidget {

  NodeScreen({super.key});


  @override
  State<NodeScreen> createState() => _NodeScreenState();

}

class _NodeScreenState extends State<NodeScreen> {
  @override
  
  NoteController noteControl =Get.put(NoteController());
  TextEditingController titleController =TextEditingController();
  TextEditingController notController =TextEditingController();
  _ShowDialog(BuildContext context){
    showDialog(context:  context ,builder:(_){
      return Center(
        child: SingleChildScrollView(
          child: AlertDialog(
            backgroundColor: Colors.brown,
            title: Text('Add Note',style: TextStyle(color: Colors.white),),
            content: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(left: 8),
                      border: InputBorder.none,
                      hintText: 'Enter Note Title',

                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: TextField(
                    controller: notController,
                    maxLines: 7,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsetsGeometry.all(8),

                      border:OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      hintText: 'Enter Note...',
                      hintStyle:TextStyle(

                      )

                    ),
                  ),
                )
              ],
            ),
            actions: [
              InkWell(
                onTap: (){
                  String date =DateTime.now().toString();
                  if(notController.text.isNotEmpty && titleController.text.isNotEmpty){
                    noteControl.addnot(titleController.text, notController.text, date);
                    notController.clear();
                    titleController.clear();

                  }
                  Get.back();
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFF5E6D3),
                    borderRadius: BorderRadius.circular(12)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text('Save',style:TextStyle(
                      color: Colors.green,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    )),
                  ),
                ),
              ),


              InkWell(
                onTap: (){
                  Get.back();
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Color(0xFFF5E6D3),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text('Cancel',style:TextStyle(
                      color: Colors.red,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    )),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
  // update

  _ShowUpdateDialog(BuildContext context,int index,NoteMode note){
    titleController.text = note.noteTitle;
    notController.text =note.note;
    showDialog(context:  context ,builder:(_){
      return Center(
        child: SingleChildScrollView(
          child: AlertDialog(
            backgroundColor: Colors.brown,
            title: Text('Update Note',style: TextStyle(color: Colors.white),),
            content: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(left: 8),
                      border: InputBorder.none,
                      hintText: 'Enter Note Title',

                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: TextField(
                    controller: notController,
                    maxLines: 7,
                    decoration: InputDecoration(
                        contentPadding: EdgeInsetsGeometry.all(8),

                        border:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)
                        ),
                        hintText: 'Enter Note...',
                        hintStyle:TextStyle(

                        )

                    ),
                  ),
                )
              ],
            ),
            actions: [
              InkWell(
                onTap: (){
                  String date =DateTime.now().toString();
                  if(notController.text.isNotEmpty && titleController.text.isNotEmpty){
                    NoteMode _note =NoteMode(titleController.text, notController.text, date);
                    noteControl.updateNote(index,_note);
                    notController.clear();
                    titleController.clear();

                  }
                  Get.back();
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Color(0xFFF5E6D3),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text('Save',style:TextStyle(
                      color: Colors.green,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    )),
                  ),
                ),
              ),


              InkWell(
                onTap: (){
                  Get.back();
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Color(0xFFF5E6D3),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text('Cancel',style:TextStyle(
                      color: Colors.red,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    )),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsetsGeometry.all(15),
          child: Text('NotePade',style: TextStyle(
            color: Colors.white,
          ),),
        ),
        backgroundColor: Colors.brown,
        bottom: PreferredSize(preferredSize: Size.fromHeight(50), child: Padding(padding: const EdgeInsetsGeometry.all(8.0),
        child:TextField(
            decoration: InputDecoration(
              hintText: 'Note Search',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15)
              )
            ),

        ),
        )),
      ),
      body: GetBuilder<NoteController>(builder: (_){
        return ListView.builder(
          // separatorBuilder: (context,index){
          //   return Divider(
          //     color: Colors.brown,
          //     thickness: 1,
          //     indent: 8,
          //     endIndent: 8,
          //   );
          // },

          itemCount: noteControl.notes.length,
          itemBuilder: (context,index){
            NoteMode Note = noteControl.notes[index];
            return Padding(
              padding: const EdgeInsets.all(2.0),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(
                  15
                )),
                child: ListTile(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>NoteShowScreen(Note)));
                  },
                  title: Text(Note.noteTitle),
                  subtitle: Text(Note.note,maxLines: 1,overflow: TextOverflow.fade,),
                  trailing: SizedBox(width: 60,child: Row(
                    children: [
                      InkWell(
                        onTap: (){
                          //noteControl.updateNote(index, NoteMode(noteTitle, note, date));
                          _ShowUpdateDialog(context,index,Note);
                        },
                        child: Icon(Icons.edit_note),
                      ),
                      SizedBox(width: 10,),
                      InkWell(
                        onTap: (){
                          noteControl.deletenot(index);

                        },
                        child: Icon(Icons.delete,color: Colors.red,),
                      )
                    ],
                  ),),

                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        _ShowDialog(context);
      },
      child: Icon(Icons.add,color: Colors.white,),
      backgroundColor: Colors.brown,
      mini: true,),
    );
  }
}
