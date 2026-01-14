import 'package:flutter/material.dart';
import 'package:recipe_admin_app/data/datahelper.dart';

class Updaterecipe extends StatefulWidget {
  final String? recipeId;
  final Map<String, dynamic>? recipe;
  const Updaterecipe({super.key, this.recipe, this.recipeId});

  @override
  State<Updaterecipe> createState() => _AddRecipeState();
}

class _AddRecipeState extends State<Updaterecipe> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _imageurl = TextEditingController();
  final TextEditingController _profileurl = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _authorname = TextEditingController();
  final TextEditingController _type = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _name.text = widget.recipe?['name'] ?? '';
    _imageurl.text = widget.recipe?['imageurl'] ?? '';
    _profileurl.text = widget.recipe?['profilepicture'] ?? '';
    _description.text = widget.recipe?['description'] ?? '';
    _authorname.text = widget.recipe?['authorname'] ?? '';
    _type.text = widget.recipe?['type'] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // NAME
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Recipe",
                ),
              ),
            ),
            // IMAGEURL
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _imageurl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Image url",
                ),
              ),
            ),
            // PROFILEPICTUREURL
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _profileurl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "profileurl",
                ),
              ),
            ),
            //DESCRITPION
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _description,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "description",
                ),
              ),
            ),
            // Authorname
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _authorname,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Authorname",
                ),
              ),
            ),

            ///type
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _type,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "type",
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () async {
                await DataHelper()
                    .updaterecipe(
                      id: widget.recipeId!,
                      name: _name.text,
                      imageurl: _imageurl.text,
                      profilepicture: _profileurl.text,
                      description: _description.text,
                      authorname: _authorname.text,
                      type: _type.text,
                    )
                    .then((value) {
                      Navigator.pop(context);
                    });
              },
              child: Text("update"),
            ),
          ],
        ),
      ),
    );
  }
}
