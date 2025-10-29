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
    final imageProvider = _pickedImage != null
        ? FileImage(_pickedImage!)
        : (widget.initialImageUrl != null
              ? NetworkImage(widget.initialImageUrl!)
              : const AssetImage(AppImages.person) as ImageProvider);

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
                      color: Colors.black.withOpacity(0.15),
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
