//flutter and dart imports
import 'package:flutter/material.dart';
//package imports
import 'package:flutter_screenutil/flutter_screenutil.dart';
//relative imports
import '../widget/add_event_widget.dart';
import '../widget/header_content_widget.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      // appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: SafeArea(
            child: Column(
              children: <Widget>[
                HeaderContentWidget(),
                40.verticalSpace,
                AddEventWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
