import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'food_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        _buildSlidshow(),
        _buildListView(),
        _buildGridView(),
      ],
    );
  }

  Widget _buildSlidshow() {
    return CarouselSlider.builder(
      options: CarouselOptions(
        aspectRatio: 5 / 3,
        viewportFraction: 0.9,
        autoPlay: true,
      ),
      itemCount: foodList1.length,
      itemBuilder: (context, index, viewIndex) {
        Food item = foodList1[index];
        return Card(
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    item.image,
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  item.title,
                  style: GoogleFonts.freehand(fontSize: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildListView() {
    return SizedBox(
      height: 300,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: foodList1.length,
        itemBuilder: (context, index) {
          Food item = foodList1[index];
          return Card(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                item.image,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      shrinkWrap: true,
      physics:  NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      itemCount: westernFoods.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3,
      ),
      itemBuilder: (context, index) {
        Food item = westernFoods[index];
        return Card(
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    item.image,
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(item.title),
              ),
            ],
          ),
        );
      },
    );
  }
}