// lib/models/product_track.dart
import 'package:flutter/material.dart';

class ProductTrack {
  Rect box;
  int firstSeen;
  int lastSeen;
  int framesSeen;
  int defectFrames;
  int maxDefects;

  ProductTrack({
    required this.box,
    required this.firstSeen,
    required this.lastSeen,
    this.framesSeen = 1,
    this.defectFrames = 0,
    this.maxDefects = 0,
  });
}
