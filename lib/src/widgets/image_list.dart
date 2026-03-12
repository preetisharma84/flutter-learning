import 'package:flutter/material.dart';
import 'package:pics/src/models/image_model.dart';

class ImageList extends StatelessWidget {
  final List<ImageModel> imageList;

  const ImageList({required this.imageList});

  @override
  Widget build(context) {
    return ListView.builder(
      itemCount: imageList.length,
      itemBuilder: (context, index) {
        return buildImage(imageList[index]);
      },
    );
  }

  Widget buildImage(ImageModel image) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
      padding: EdgeInsets.all(20.0),
      margin: EdgeInsets.all(20.0),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 10.0),
            child: Image.network(image.url),
          ),
          Text(image.author),
        ],
      ),
    );
  }
}
