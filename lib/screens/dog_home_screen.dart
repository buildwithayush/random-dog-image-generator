import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:randomdogimagegenerator/models/dog_photos_model.dart';

class DogHomeScreen extends StatefulWidget {
  const DogHomeScreen({super.key});

  @override
  State<DogHomeScreen> createState() => _DogHomeScreenState();
}

class _DogHomeScreenState extends State<DogHomeScreen> {
  @override
  void initState() {
    super.initState();
    getDogImage();
  }

  bool isLoading = false;

  DogPhotosModel? dogphotos;
  Future<void> getDogImage() async {
    setState(() {
      isLoading = true;
    });
    Response response = await http.get(
      Uri.parse('https://dog.ceo/api/breeds/image/random'),
    );

    if (response.statusCode == 200) {
      dynamic data = jsonDecode(response.body);
      dogphotos = DogPhotosModel.fromMap(data);
    } else {
      debugPrint('Error Happens ${response.statusCode}');
    }

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: Text(
          ' Random Dog Photos Generator',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),

      body: Container(
        width: double.infinity,
        color: Colors.grey.shade100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isLoading
                ? CircularProgressIndicator()
                : dogphotos != null
                ? Container(
                    width: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        dogphotos!.message!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                : Text('No Photo Yet', style: TextStyle(fontSize: 16)),

            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: isLoading ? null : getDogImage,
              child: Text(
                'New Dog Image',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
