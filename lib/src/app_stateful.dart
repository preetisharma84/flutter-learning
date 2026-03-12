import 'package:flutter/material.dart';
import 'package:http/http.dart' show get;
import 'package:pics/src/widgets/image_list.dart';
import 'dart:convert';
import 'models/image_model.dart';

class AppStateful extends StatefulWidget {
  const AppStateful({super.key});

  @override
  createState() {
    return AppState();
  }
}

class AppState extends State<AppStateful> {
  int counter = 0;
  String imageUrl = 'https://picsum.photos/id/';
  List<ImageModel> images = [];

  void fetchImage() async {
    counter++;
    var response = await get(Uri.parse('$imageUrl$counter/info'));
    var imageModel = ImageModel.fromJson(json.decode(response.body));
    setState(() {
      images.add(imageModel);
    });
    // print(imageModel.toString());
  }

  @override
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        // This is the text that will update when we click the button
        body: ImageList(imageList: images),

        // This is the button that we will click to update our counter
        floatingActionButton: FloatingActionButton(
          onPressed: fetchImage,
          shape: CircleBorder(),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        ),

        //The toolbar at the top of the app
        appBar: AppBar(
          title: const Text("Let's see some images!"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
