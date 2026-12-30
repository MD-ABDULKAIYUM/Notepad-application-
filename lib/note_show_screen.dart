import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:notepad/modelClass/modelClass.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'noteController/noteController.dart';
class NoteShowScreen extends StatefulWidget {
   NoteShowScreen(this.Note);
  NoteMode Note;


  @override
  State<NoteShowScreen> createState() => _NoteShowScreenState();
}

class _NoteShowScreenState extends State<NoteShowScreen> {
  bool isSelected =false;
  NoteController noteControl =Get.put(NoteController());
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       // title: Text(widget.Note.noteTitle),
       backgroundColor: Colors.brown,
       actions: [
         IconButton(onPressed: (){
           isSelected =!isSelected;
           setState(() {

           });
         }, icon: Icon(Icons.favorite),color: isSelected?Colors.red:Colors.white),
         IconButton(onPressed: () async{
           await Clipboard.setData(ClipboardData(text: widget.Note.note));

         }, icon: Icon(Icons.copy),color: Colors.white,),
         IconButton(onPressed: ()async{
           await SharePlus.instance.share(ShareParams(
             text: '${widget.Note.noteTitle}\n${widget.Note.date}\n\n${widget.Note.note}',
           ));
         }, icon: Icon(Icons.share,color: Colors.white,)),
         IconButton(onPressed: (){}, icon: Icon(Icons.more_vert,color: Colors.white,))

       ],
       leading: IconButton(onPressed: (){
         Navigator.pop(context);
       }, icon: Icon(Icons.arrow_back),color: Colors.white,),
     ),
     body: SingleChildScrollView(
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Padding(
             padding: const EdgeInsets.only(left: 8),
             child: Text(widget.Note.date,style: TextStyle(
               fontSize: 15,
               fontWeight: FontWeight.w500
             ),),
           ),
           Card(
             child: Padding(
               padding: const EdgeInsets.only(left: 8),
               child: SelectableText(widget.Note.noteTitle,style: TextStyle(
                 fontSize: 30,
                 fontWeight: FontWeight.bold,
                 color: Colors.black,
               ),),
             ),
           ),
           SizedBox(height: 15,),
           Padding(
             padding: const EdgeInsets.only(left: 8.0),
             child: SelectableText(widget.Note.note,style: TextStyle(
               fontSize: 22,
               color: Colors.black
             ),),
           )
         ],
       ),
     ),
   );
  }
}
