import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:nikeapp/Screens/NikeScreens.dart';

import '../cubit/shoes_cubit.dart';
import '../service/api_service.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  @override
  void initState() {
    super.initState();
    context.read<ShoesCubit>().fetchShoes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: BlocBuilder<ShoesCubit, ShoesState>(
          builder: (context, state) {
            if (state is ShoesLoading) {
              return  Center(child: CircularProgressIndicator());
            }

            if (state is ShoesLoaded) {
              final shoes = state.shoes;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Welcome Devin",
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                   SizedBox(height: 16),
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 160,
                      autoPlay: true,
                    ),
                    items: shoes.take(5).map((item) {
                      return Container(
                        margin:  EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: NetworkImage(item.image),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Container(
                          padding:  EdgeInsets.all(16),
                          color: Colors.black.withOpacity(0.3),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item.name,
                                style:  TextStyle(
                                    color: Colors.white,
                                    fontSize: 16),
                              ),
                              Text(
                                "\$${item.price}",
                                style:
                                     TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                   SizedBox(height: 20),
                   Text("Categories",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                   SizedBox(height: 10),

                  Row(
                    children:  [
                      Chip(label: Text("All")),
                      SizedBox(width: 8),
                      Chip(label: Text("Latest")),
                      SizedBox(width: 8),
                      Chip(label: Text("Popular")),
                    ],
                  ),

                   SizedBox(height: 20),
                  Expanded(
                    child: GridView.builder(
                      itemCount: shoes.length,
                      gridDelegate:
                           SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context, index) {
                        final item = shoes[index];

                        return InkWell(
                          onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NikeScreens(item: item),
                                ),
                              );
                          },
                          child: Container(
                            margin:  EdgeInsets.all(8),
                            padding:  EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Image.network(item.image, height: 100),
                                 SizedBox(height: 10),
                                Text(item.name),
                                Text("\$${item.price}",
                                    style: const TextStyle(
                                        color: Colors.red)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              );
            }

            return  Center(child: Text("Xatolik"));
          },
        ),
      ),
    );
  }
}