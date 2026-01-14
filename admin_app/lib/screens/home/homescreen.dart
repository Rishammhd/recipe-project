import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_admin_app/screens/home/updaterecipe.dart';

import 'package:recipe_admin_app/screens/profilescreen/profilescreen.dart';
import 'package:recipe_admin_app/screens/recipe%20details/recipedetailscreen.dart';
import 'package:recipe_admin_app/screens/search%20screen/searchscreen.dart';
import 'package:recipe_admin_app/data/datahelper.dart';
import 'package:recipe_admin_app/widgets/timestamp.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List _pages;
  int currentindex = 0;
  @override
  void initState() {
    super.initState();
    _pages = [Homepagecontent(), SearchScreen(), ProfileScreen()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/addscreen');
        },
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        type: BottomNavigationBarType.fixed,

        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            activeIcon: Icon(Icons.person),
            label: "Person",
          ),
        ],
      ),
      body: _pages[currentindex],
    );
  }
}

class Homepagecontent extends StatelessWidget {
  const Homepagecontent({super.key});

  String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return "Good Afternoon";
    } else {
      return "Good Evening";
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${greeting()},\nWelcome Admin",
                style: GoogleFonts.playfair(
                  fontSize: 25,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Do you prefer plant-based recipes?",
                style: TextStyle(
                  color: const Color.fromARGB(150, 0, 0, 0),
                  fontSize: 15,
                ),
              ),
              SizedBox(height: 5),
              //BOX YES OR BUTTONS
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //YES PNG
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        height: 150,
                        decoration: BoxDecoration(
                          color: Color(0xFF26A69A),
                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/recipe/leonardo.png",
                              fit: BoxFit.contain,
                              height: 78,
                            ),
                            Text(
                              "Yes",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  //NO PNG
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        height: 150,

                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/recipe/leonardo.png",
                              fit: BoxFit.contain,
                              height: 78,
                            ),
                            Text(
                              "No",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 17, 16, 16),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // TEXT TODAY
              Text(
                "Today's Story",
                style: GoogleFonts.playfair(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 8),
              // ALL UI UNDER TODAY STORY
              StreamBuilder<QuerySnapshot>(
                stream: DataHelper().getrecipes(),
                builder: (context, AsyncSnapshot snapshot) {
                  if (!snapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final docs = snapshot.data!.docs;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final data = docs[index];
                      final recipedata = data.data() as Map<String, dynamic>;
                      final recipeid = data.id;
                      final userid = FirebaseAuth.instance.currentUser!.uid;
                      final likedby = List.from(recipedata['likedby'] ?? []);
                      final likes = recipedata['likescount'] ?? 0;
                      final isliked = likedby.contains(userid);
                      final createdat = recipedata['createdat'];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () async {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => Updaterecipe(
                                          recipe: recipedata,
                                          recipeId: recipeid,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: Icon(Icons.edit_note),
                                ),
                                IconButton(
                                  onPressed: () async {
                                    await DataHelper().deleterecipe(recipeid);
                                  },
                                  icon: Icon(Icons.delete),
                                ),
                              ],
                            ),
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => Recipedetailscreen(
                                          recipe: recipedata,
                                        ),
                                      ),
                                    );
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(30),
                                    child: Image.network(
                                      data['imageurl'],
                                      height: 200,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                //likebutton
                                Positioned(
                                  top: 12,
                                  right: 12,
                                  child: GestureDetector(
                                    onTap: () {
                                      DataHelper().likecount(recipeid, likedby);
                                    },
                                    child: Container(
                                      height: 36,
                                      constraints: BoxConstraints(
                                        minWidth: 70,
                                        maxWidth: 90,
                                      ),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF1F1F1),
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            isliked
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: Colors.red,
                                          ),
                                          SizedBox(width: 5),
                                          Text("$likes"),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      ClipOval(
                                        child: Image.network(
                                          data['profilepicture'],
                                          width: 20,
                                          height: 20,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      SizedBox(width: 8),

                                      Text(
                                        data['authorname'],
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            5,
                                            128,
                                            115,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Text(
                                  createdat != null ? timeago(createdat) : '',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              data['name'],
                              style: GoogleFonts.playfair(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
