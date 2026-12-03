import 'package:flutter/material.dart';
import 'package:recipeapp/models/recipe.dart';
import 'package:recipeapp/screens/details.dart';
import 'package:recipeapp/services/api_services.dart';

class Recipecard extends StatefulWidget {
  const Recipecard({super.key});

  @override
  State<Recipecard> createState() => _RecipecardState();
}

class _RecipecardState extends State<Recipecard> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FutureBuilder<List<Recipe>>(
        future: ApiServices().getRecipe(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("No Data ${snapshot.error}"));
          }
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final recipe = snapshot.data!;

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
            ),
            itemCount: recipe.length,
            itemBuilder: (context, index) {
              final i = recipe[index];
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        i.image,
                        width: double.infinity,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Container(
                      alignment: Alignment.topLeft,
                      child: Text(
                        i.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      alignment: Alignment.topLeft,
                      child: Text(
                        i.cuisine,
                        style: TextStyle(fontWeight: FontWeight.w200),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.star,color: Colors.orange,size: 18,),
                            Text((i.rating).toString()),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailsPage(id: i.id),
                              ),
                            );
                          },
                          child: Text("View"),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
