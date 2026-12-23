import 'package:flutter/material.dart';

class SimpleGridView extends StatelessWidget {
  const SimpleGridView({Key? key,
  required this.view, required this.data,}) : super(key: key);

  final int crossAxisCount = 2;
  final double childAspectRatio = 3/2;
  final double crossAxisSpacing = 20;
  final double mainAxisSpacing = 20;
  final bool? animate = false;

  final List<dynamic> data;
  final Widget Function(dynamic data) view;

  @override
  Widget build(BuildContext context) {

    dynamic container = GridView(
      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          crossAxisSpacing: crossAxisSpacing,
          mainAxisExtent: mainAxisSpacing
      ),
      children:[
        ...(data.map((element) => view(data)).toList())
      ]
    );
    return container;
  }
}

class GridCount extends StatelessWidget {
  const GridCount({Key? key,
    required this.view, required this.data,}) : super(key: key);

  final int crossAxisCount = 2;
  final double childAspectRatio = 3/2;
  final double crossAxisSpacing = 20;
  final double mainAxisSpacing = 20;
  final bool? animate = false;

  final List<dynamic> data;
  final Widget Function(dynamic data) view;

  @override
  Widget build(BuildContext context) {

    dynamic container = GridView.count(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: crossAxisSpacing,
        children:[
          ...(data.map((element) => view(data)).toList())
        ]
    );

    return container;
  }
}

class GridBuilder extends StatelessWidget {
  const GridBuilder({Key? key,
    required this.view, required this.data,}) : super(key: key);

  final int crossAxisCount = 2;
  final double childAspectRatio = 3/2;
  final double crossAxisSpacing = 20;
  final double mainAxisSpacing = 20;
  final bool? animate = false;

  final List<dynamic> data;
  final Widget Function(dynamic data) view;

  @override
  Widget build(BuildContext context) {
    dynamic container = GridView.builder(
        gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: crossAxisSpacing,
            mainAxisExtent: mainAxisSpacing
        ),
        itemCount: data.length,
        itemBuilder: (context,index){
          var element = data[index];
          return view(element);
        },
    );
    return container;
  }
}