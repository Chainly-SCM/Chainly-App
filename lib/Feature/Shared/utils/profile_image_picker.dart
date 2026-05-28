import 'dart:io';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileImagePicker extends StatefulWidget {
  final double size;
  final String? initialImageUrl;
  final void Function(File)? onImageSelected;

  /// When false the picker will display the image but won't allow editing/selecting a new one.
  final bool enableEditing;

  const ProfileImagePicker({
    super.key,
    this.size = 100,
    this.initialImageUrl,
    this.onImageSelected,
    this.enableEditing = true,
  });

  @override
  State<ProfileImagePicker> createState() => _ProfileImagePickerState();
}

class _ProfileImagePickerState extends State<ProfileImagePicker> {
  File? _pickedImage;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = File(image.path);
      });
      if (widget.onImageSelected != null) {
        widget.onImageSelected!(_pickedImage!);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Choose the correct ImageProvider depending on the source:
    // - picked file -> FileImage
    // - initialImageUrl starting with http/https -> NetworkImage
    // - initialImageUrl starting with file:// -> FileImage from URI
    // - otherwise treat initialImageUrl as an asset path -> AssetImage
    // No local default image: if there's no picked image and no initialImageUrl,
    // we intentionally leave the backgroundImage null so the CircleAvatar
    // shows only its backgroundColor. The backend is expected to return a
    // default avatar image when appropriate.
    ImageProvider? imageProvider;
    if (_pickedImage != null) {
      imageProvider = FileImage(_pickedImage!);
    } else if (widget.initialImageUrl != null &&
        widget.initialImageUrl!.isNotEmpty) {
      final url = widget.initialImageUrl!;
      if (url.startsWith('http://') || url.startsWith('https://')) {
        imageProvider = NetworkImage(url);
      } else if (url.startsWith('file://')) {
        // Convert file URI to filesystem path
        final file = File(Uri.parse(url).toFilePath());
        imageProvider = FileImage(file);
      } else {
        // treat as an asset path
        imageProvider = AssetImage(url);
      }
    } else {
      imageProvider = null;
    }

    return Stack(
      children: [
        Container(
          width: widget.size,
          height: widget.size,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.greyLight,
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: (widget.size - 12) / 2,
            backgroundImage: imageProvider,
            backgroundColor: Colors.transparent,
          ),
        ),

        if (widget.enableEditing)
          Positioned(
            bottom: 0,
            right: 4,
            child: GestureDetector(
              onTap: _pickImage,

              child: Container(
                color: AppColors.white,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Color(0xffF6F6F6),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Image.asset(
                  AppImages.camera,
                  width: widget.size * 0.2,
                  height: widget.size * 0.2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
