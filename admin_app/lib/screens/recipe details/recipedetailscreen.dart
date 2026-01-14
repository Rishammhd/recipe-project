import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_admin_app/widgets/squareicon.dart';
import 'package:share_plus/share_plus.dart';

class Recipedetailscreen extends StatefulWidget {
  final Map<String, dynamic> recipe;
  const Recipedetailscreen({super.key, required this.recipe});

  @override
  State<Recipedetailscreen> createState() => _RecipedetailscreenState();
}

class _RecipedetailscreenState extends State<Recipedetailscreen> {
  bool isbookmarked = false;
  void selectedbookmark() {
    setState(() {
      isbookmarked = !isbookmarked;
    });
  }

  void sharrecipe() {
    SharePlus.instance.share(
      ShareParams(
        text: "${widget.recipe['name']}\n\n${widget.recipe['description']}",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final List likedBy = List.from(widget.recipe['likedby'] ?? []);
    final bool isLiked = likedBy.contains(userId);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: squareiconbutton(
            onTap: () {
              Navigator.pop(context);
            },
            icon: Icons.arrow_back,
            color: Colors.black,
          ),
        ),
        actions: [
          squareiconbutton(
            icon: isLiked ? Icons.favorite : Icons.favorite_border,
            color: isLiked ? Colors.red : Colors.black,
          ),
          SizedBox(width: 10),
          squareiconbutton(
            onTap: selectedbookmark,
            icon: isbookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: isbookmarked ? Colors.black : Colors.black,
          ),
          SizedBox(width: 10),
          squareiconbutton(
            onTap: sharrecipe,
            icon: Icons.share,
            color: Colors.black,
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  widget.recipe['name'],
                  style: GoogleFonts.playfair(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        //  RECIPE AUTHOR
                        ClipOval(
                          child: Image.network(
                            widget.recipe['profilepicture'],
                            width: 20,
                            height: 20,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 10),
                        //author name
                        Text(
                          widget.recipe['authorname'],
                          style: TextStyle(
                            color: const Color.fromARGB(255, 3, 126, 113),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text("4hours ago"),
                ],
              ),

              // IMAGE
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.network(
                    widget.recipe['imageurl'],

                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  widget.recipe['description'],
                  style: TextStyle(color: const Color.fromARGB(161, 0, 0, 0)),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Comments",
                    style: GoogleFonts.playfair(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    "More",
                    style: GoogleFonts.playfair(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
