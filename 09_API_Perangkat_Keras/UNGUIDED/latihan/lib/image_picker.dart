import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

enum ImageSourceType { gallery, camera }

class ImageFromGalleryEx extends StatefulWidget {
  final ImageSourceType type;
  const ImageFromGalleryEx(this.type, {Key? key}) : super(key: key);

  @override
  State<ImageFromGalleryEx> createState() => _ImageFromGalleryExState();
}

class _ImageFromGalleryExState extends State<ImageFromGalleryEx> {
  Uint8List?
  imageBytes; // kita pakai bytes, bukan File, biar aman di Android baru

  @override
  void initState() {
    super.initState();
    _getImage();
  }

  Future<void> _getImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: widget.type == ImageSourceType.camera
            ? ImageSource.camera
            : ImageSource.gallery,
      );

      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        setState(() {
          imageBytes = bytes;
        });
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal mengambil gambar: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Picked Image"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: imageBytes == null
            ? const Text("No image selected.")
            : Image.memory(
                imageBytes!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
      ),
    );
  }
}
