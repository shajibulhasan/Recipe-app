import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:module_31_assignment/presentation/screen/recipe_details.dart';
import 'package:module_31_assignment/presentation/screen/search_screen.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../provider/recipe_provider.dart';
import '../widget/recipe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = [
    'All',
    'Italian',
    'Chinese',
    'Mexican',
    'Indian',
    'French',
    'Japanese',
  ];

  String _selectedCategory = 'All';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().fetchRecipesByCategory(_selectedCategory);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Hello!', style: TextStyle(color: Colors.white ),),
            const Text('Shajibul Hasan Soaib', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),),
          ],
        ),
        centerTitle: false,
        leading: Padding(
          padding: const EdgeInsets.all(6.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CachedNetworkImage(imageUrl: AppStrings.profileImageUrl),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Favorites'),
                    content: Text('This feature is coming soon!'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('OK'),
                      ),
                    ],
                  );
                },
              );
            },
            icon: const Icon(Icons.favorite_border),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
              const SizedBox(height: 10),
              _buildCategoryCard(),

              const SizedBox(height: 20),
              const Text('Popular Recipes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),

              // ২. Popular Recipes (Horizontal List)
              SizedBox(
                height: 200,
                child: Consumer<RecipeProvider>(
                  builder: (context, provider, child) {
                    // ... Loading logic ...
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.categoryRecipes.length,
                      itemBuilder: (context, index) => RecipeCard(recipe: provider.categoryRecipes[index]),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              const Text('Recipes of The Weeks', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),

              Consumer<RecipeProvider>(
                builder: (context, provider, child) {

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.categoryRecipes.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          InkWell(
                            onTap: (){
                              final recipe = provider.categoryRecipes[index];
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>RecipeDetails(recipe: recipe,)));
                            },
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: provider.categoryRecipes[index].image,
                                  height: 78,
                                  width: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(provider.categoryRecipes[index].title),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: AppColors.starColor,
                                        size: 14,
                                      ),
                                      Text(
                                        '4.5',
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              trailing: Icon(
                                Icons.bookmark_add,
                                size: 25,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          Divider(color: AppColors.grey200, thickness: 1),
                        ],
                      );
                    },
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == _selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
                context.read<RecipeProvider>().fetchRecipesByCategory(
                  _selectedCategory,
                );
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey,
                  ),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? AppColors.white70 : AppColors.grey,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
