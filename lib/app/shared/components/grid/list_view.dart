import 'package:flutter/cupertino.dart';

class SimpleListView extends StatelessWidget {
  const SimpleListView({Key? key,
    required this.view, required this.data,}) : super(key: key);
  final bool? animate = false;

  final List<dynamic> data;
  final Widget Function(dynamic data) view;


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: data.length,
        itemBuilder: (ctx,index){
          var element = data[index];
          return view(element);
        }
    );
  }
}
