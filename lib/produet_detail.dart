import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'product_model.dart';


class ProductDetailScreen extends StatefulWidget {
  // const DetailScreen({super.key});

  ProductModel item;

  ProductDetailScreen(this.item);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final item = this.widget.item;

    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      body: ListView(
        padding: EdgeInsets.all(8),
        children: [
          _buildSlideShow(),
          Card(
            child: ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text(item.title),
            ), // ListTile
          ), // Card
          Card(child: ListTile(title: Text(item.description))),
          Card(
            child: ListTile(
              leading: Icon(Icons.category),
              title: Text(item.category.name),
            ), // ListTile
          ), // Card
          Card(
            child: ListTile(
              leading: FaIcon(FontAwesomeIcons.dollarSign),
              title: Text(item.price.toStringAsFixed(2)),
            ), // ListTile
          ), // Card
          FilledButton.icon(
            onPressed: () {},
            label: Text("Add To Cart"),
            icon: FaIcon(FontAwesomeIcons.cartPlus),
          ), // FilledButton.icon
        ],
      ), // ListView
    ); // Scaffold
  }

  Widget _buildSlideShow() {
    final images = this.widget.item.images;
    return CarouselSlider.builder(
      options: CarouselOptions(enlargeCenterPage: true, aspectRatio: 1 / 1),
      itemCount: images.length,
      itemBuilder: (context, index, viewIndex) {
        final pic = images[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: pic,
            placeholder: (_, _) => Container(color: Colors.grey),
            errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
            fit: BoxFit.cover,
            width: double.maxFinite,
          ), // CachedNetworkImage
        ); // ClipRRect
      },
    ); // CarouselSlider.builder
  }
}