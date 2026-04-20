import 'package:flutter/material.dart';
import 'package:nikeapp/models/shoes_model.dart';

class NikeScreens extends StatelessWidget {
  final ShoesModel item;

  const NikeScreens({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Image.network(item.image),
          Text(item.name),
          Text("\$${item.price}"),
          Text(item.description),
        ],
      ),
    );
  }
}