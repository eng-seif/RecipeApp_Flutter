import 'package:flutter/material.dart';
import 'package:recipeapp/models/recipe.dart';
import 'package:recipeapp/services/api_services.dart';

class DetailsPage extends StatefulWidget {
  final int id;
  const DetailsPage({super.key, required this.id});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Details")),

      body: FutureBuilder<Recipe>(
        future: ApiServices().getSingleRecipe(widget.id),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("No data"));
          }
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
      
          final recipe = snapshot.data!;
          return SingleChildScrollView(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.network(
                  recipe.image,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
                  
                Padding(
                  padding: const EdgeInsets.only(top: 280),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 30,vertical: 10),
                          alignment: Alignment.topLeft,
                          child: Text(
                            recipe.name,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                  
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 10,
                          ),
                          child: Row(
                            spacing: 10,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white, // ده المهم
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.deepOrangeAccent,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(recipe.rating.toString()),
                                  ],
                                ),
                              ),
                  
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white, // ده المهم
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.timelapse, size: 18),
                                    const SizedBox(width: 4),
                                    Text(
                                      "${recipe.prepTimeMinutes.toString()} min",
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                  
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  "Ingredients",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              ...recipe.ingredients.map(
                                (item) => Padding(
                                  padding: EdgeInsets.all(8),
                  
                                  child: Text("• $item"),
                                ),
                              ),
                            ],
                          ),
                        ),
                  
                        Padding(
                          padding: EdgeInsetsGeometry.symmetric(
                            horizontal: 30,
                            vertical: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  "Instructions",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              ...recipe.instructions.map(
                                (item) => Padding(
                                  padding: EdgeInsets.all(8),
                                  child: Text("• $item"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
