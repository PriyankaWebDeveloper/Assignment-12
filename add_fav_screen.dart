import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_fav_places/model/fav_place.dart';
import 'package:my_fav_places/provider/fav_place_provider.dart';

class AddFavScreen extends ConsumerStatefulWidget {
  const AddFavScreen({super.key});

  @override
  ConsumerState<AddFavScreen> createState() => _AddFavScreenState();
}

class _AddFavScreenState extends ConsumerState<AddFavScreen> {
  final TextEditingController_titleEditingController = TextEditingController();
  final TextEditingController_noteEditingController = TextEditingController();
  final ImagePicker_picker = ImagePicker();

  File? _selectedImage;
  final _formKey = GlobalKey<FormState>();

  Future<void> _pickImage() async {
    XFile? pickedImage = await ImagePicker_picker.pickImage(
      source: ImageSource.camera,
    );
    if (pickedImage == null) return;
    setState(() {
      _selectedImage = File(pickedImage.path);
    });
  }

  void_savePlace() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an image'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    //favoriteProductProvider
    //ref.read(favPlaceProvider.notifier).addFavPlace(favPlace)
    ref
        .read(favPlaceProvider.notifier)
        .addFavPlace(
          FavPlace(
            id: DateTime.now().toString(),
            title: TextEditingController_titleEditingController.text,
            note: TextEditingController_noteEditingController.text,
            image: _selectedImage!,
          ),
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Favorite Places",
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _selectedImage == null
                    ? ElevatedButton(
                        onPressed: _pickImage,
                        child: Text("Click Photo"),
                      )
                    : Image.file(
                        _selectedImage!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                SizedBox(height: 20),

                TextFormField(
                  controller: TextEditingController_titleEditingController,
                  decoration: InputDecoration(
                    labelText: "Your Title",

                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter a Title";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 22),
                TextFormField(
                  controller: TextEditingController_noteEditingController,
                  decoration: InputDecoration(
                    labelText: "Your Short Note",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter a Note";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                      child: Text(
                        "Cancel",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(color: Colors.red),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: void_savePlace,
                      child: const Text("Save"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
