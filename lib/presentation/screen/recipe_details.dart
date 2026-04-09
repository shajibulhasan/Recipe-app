import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:module_31_assignment/presentation/screen/video_player_screen.dart';

import '../../domain/entities/recipe.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetails({super.key, required this.recipe});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [

          SliverAppBar(
            expandedHeight: 350,
            backgroundColor: Colors.white,
            elevation: 0,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white.withValues(alpha: 0.7),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.7),
                  child: const Icon(Icons.bookmark_border, color: Colors.black),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: recipe.image,
                fit: BoxFit.cover,
              ),
            ),
          ),


          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          recipe.title,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.star, color: Colors.orange, size: 18),
                            Text(" 5.0", style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),


                  Row(
                    children: [
                      _buildInfoIcon(Icons.timer_outlined, "20 mins"),
                      const SizedBox(width: 15),
                      _buildInfoIcon(Icons.bar_chart_outlined, "Medium"),
                      const SizedBox(width: 15),
                      _buildInfoIcon(Icons.local_fire_department_outlined, "100 Cal"),
                    ],
                  ),
                  const SizedBox(height: 20),


                  const Row(
                    children: [
                      CircleAvatar(radius: 15, child: Icon(Icons.person, size: 20)),
                      SizedBox(width: 10),
                      Text("Kadin Curtis", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 25),


                  const Text("Ingredients", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),


                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildIngredientItem("White rice", "1 Pet", Icons.rice_bowl),
                        _buildIngredientItem("Shrimp", "5 Seeds", Icons.set_meal),
                        _buildIngredientItem("Squid", "3 Seeds", Icons.waves),
                        _buildIngredientItem("Soy Sauce", "Enough", Icons.liquor),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),


                  const Text("Description", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    "Enjoy the tantalizing flavors of our Seafood Fried Rice a savory blend of fragrant rice, succulent shrimp, tender squid, and delectable clams...",
                    style: TextStyle(color: Colors.grey.shade600, height: 1.5),
                  ),
                  const SizedBox(height: 30),


                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade900,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VideoPlayerScreen(
                              videoUrl: 'https://www.youtube.com/watch?v=39tPdZx-kR4',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.play_circle_fill, color: Colors.white),
                      label: const Text("Watch Videos", style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildInfoIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 5),
        Text(text, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }


  Widget _buildIngredientItem(String name, String qty, IconData icon) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.grey.shade100,
            child: Icon(icon, color: Colors.orange, size: 30),
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(qty, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}