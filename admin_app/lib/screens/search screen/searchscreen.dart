import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_admin_app/data/datahelper.dart';
import 'package:recipe_admin_app/widgets/timestamp.dart';
import 'package:recipe_admin_app/widgets/squareicon.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchScreen> {
  final TextEditingController _searchbar = TextEditingController();
  String searchtext = "";
  String selectedfilter = 'latest';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: 20),
            // search bar
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: TextFormField(
                controller: _searchbar,
                onChanged: (value) {
                  setState(() {
                    searchtext = value.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: _searchbar.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchbar.clear();
                            setState(() {});
                          },
                          icon: Icon(Icons.close),
                        )
                      : null,
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: squareiconbutton(
                onTap: () {},
                icon: Icons.filter_list,
                color: Colors.black,
              ),
            ),
            // search list
            Expanded(
              child: searchtext.isEmpty
                  ? Center(child: Text("No items "))
                  : StreamBuilder<QuerySnapshot>(
                      stream: DataHelper().searchrecipe(searchtext),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return const Center(child: Text("no items found"));
                        }
                        final recipe = snapshot.data!.docs;

                        return MasonryGridView.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 20,
                          itemCount: recipe.length,

                          itemBuilder: (context, index) {
                            final data =
                                recipe[index].data() as Map<String, dynamic>;
                            final createdat = data['createdat'];
                            final likescount = data['likescount'] ?? 0;
                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                              elevation: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // IMAGE OF RECIPE
                                  LayoutBuilder(
                                    builder: (context, contraints) {
                                      return SizedBox(
                                        height: contraints.maxWidth * 1.1,
                                        child: Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  const BorderRadius.only(
                                                    topLeft: Radius.circular(
                                                      28,
                                                    ),
                                                    topRight: Radius.circular(
                                                      98,
                                                    ),
                                                    bottomLeft: Radius.circular(
                                                      18,
                                                    ),
                                                    bottomRight:
                                                        Radius.circular(18),
                                                  ),
                                              child: Image.network(
                                                data['imageurl'],
                                                width: double.infinity,
                                                height: double.infinity,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Positioned(
                                              top: 8,
                                              left: 8,
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 4,
                                                  horizontal: 8,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                    178,
                                                    158,
                                                    158,
                                                    158,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  createdat != null
                                                      ? times(createdat)
                                                      : '',
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            //likes
                                            Positioned(
                                              top: 8,
                                              right: 8,
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 4,
                                                  horizontal: 8,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                    178,
                                                    158,
                                                    158,
                                                    158,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.favorite_border,
                                                      size: 15,
                                                    ),
                                                    Text("$likescount"),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  //profle
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        CircleAvatar(
                                          radius: 16,
                                          backgroundImage: NetworkImage(
                                            data['profilepicture'],
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data['authorname'],

                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.teal,
                                                ),
                                              ),
                                              Text(
                                                'kitchenstories',
                                                style: TextStyle(
                                                  color: const Color.fromARGB(
                                                    214,
                                                    158,
                                                    158,
                                                    158,
                                                  ),
                                                  fontSize: 13,
                                                ),
                                              ),
                                              Text(
                                                data['name'],
                                                softWrap: true,
                                                maxLines: 5,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.playfair(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
