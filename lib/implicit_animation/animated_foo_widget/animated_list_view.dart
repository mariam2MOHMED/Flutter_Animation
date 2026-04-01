import 'package:flutter/material.dart';

class AnimatedListViewDemo extends StatefulWidget {
  const AnimatedListViewDemo({super.key});

  @override
  State<AnimatedListViewDemo> createState() => _AnimatedListViewDemoState();
}

class _AnimatedListViewDemoState extends State<AnimatedListViewDemo> {
 List<String>names=["mariam","nadian","hager"];
 final GlobalKey<AnimatedListState>_key=GlobalKey<AnimatedListState>();
 _addItem(){
 names.add( "Ahmed ${names.length+1}");
   _key.currentState?.insertItem(names.length-1);

 }
 //✔️ store removable item → خزّني العنصر
 // ✔️ remove from animation → نادِ removeItem
 // ✔️ show it in animation → استخدميه في الـ builder
 // ✔️ remove from list → امسحيه من الليست
 _removeItem(int index){
final removableItem=names[index];
_key.currentState!.removeItem(index, (context,animation){
  return ScaleTransition(scale: animation,child: Text(removableItem),);
});
names.removeAt(index);
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        _addItem();
      },child: Icon(Icons.add),),
      body: Column(
        children: [
Expanded(child: AnimatedList(
    key: _key,
    initialItemCount: names.length,
    itemBuilder: ((context, index, animation){
      return
        SizeTransition(sizeFactor: animation,child:   Padding(padding: EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              Text(names[index],style: TextStyle(
                  color: Colors.black,fontSize: 22.0,fontWeight: FontWeight.bold
              ),),
              IconButton(onPressed: (){
                _removeItem(index);
              }, icon: Icon(Icons.delete,color: Colors.red,
              size: 22.0,
              ))
            ],
          )
        ) ,);
    })))
        ],
      ),
    );
  }
}
