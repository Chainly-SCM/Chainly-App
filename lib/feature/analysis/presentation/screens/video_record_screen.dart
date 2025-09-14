// import 'dart:io';
// import 'package:camera/camera.dart';
// import 'package:chainly/feature/analysis/presentation/widgets/video_player.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:path/path.dart' as path;
// import 'package:path_provider/path_provider.dart';

// import 'package:chainly/feature/analysis/logic/cubit/video_analysis_cubit.dart';

// class VideoRecorderScreen extends StatefulWidget {
//   final CameraDescription camera;
//   const VideoRecorderScreen({super.key, required this.camera});

//   @override
//   State<VideoRecorderScreen> createState() => _VideoRecorderScreenState();
// }

// class _VideoRecorderScreenState extends State<VideoRecorderScreen> {
//   late CameraController _controller;
//   late Future<void> _initializeControllerFuture;
//   bool _isRecording = false;
//   File? _recordedFile;

//   @override
//   void initState() {
//     super.initState();
//     _controller = CameraController(widget.camera, ResolutionPreset.medium);
//     _initializeControllerFuture = _controller.initialize();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Future<void> _startOrStopRecording() async {
//     if (_isRecording) {
//       final file = await _controller.stopVideoRecording();
//       setState(() {
//         _isRecording = false;
//         _recordedFile = File(file.path);
//       });

//       // إرسال الفيديو إلى Cubit لرفعه وتحليله
//       if (_recordedFile != null) {
//         final request = UploadVideoFileRequest(file: _recordedFile!);
//         context.read<VideoProcessCubit>().analyzeAndDownload(request);
//       }
//     } else {
//       await _initializeControllerFuture;
//       final dir = await getTemporaryDirectory();
//       final filePath = path.join(
//         dir.path,
//         '${DateTime.now().millisecondsSinceEpoch}.mp4',
//       );
//       await _controller.startVideoRecording();
//       setState(() => _isRecording = true);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<VideoProcessCubit, VideoProcessState>(
//       listener: (context, state) {
//         if (state is VideoProcessSuccess) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder:
//                   (_) => VideoPlayerWidget(videoUrl: state.response.videoUrl),
//             ),
//           );
//         } else if (state is VideoProcessError) {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text('error ${state.message}')));
//         }
//       },
//       builder: (context, state) {
//         return Scaffold(
//           backgroundColor: Colors.black,
//           body: FutureBuilder<void>(
//             future: _initializeControllerFuture,
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.done) {
//                 return Stack(
//                   children: [
//                     Positioned.fill(child: CameraPreview(_controller)),

//                     Positioned(
//                       top: 40,
//                       left: 16,
//                       child: CircleAvatar(
//                         backgroundColor: Colors.white70,
//                         child: IconButton(
//                           icon: const Icon(
//                             Icons.arrow_back,
//                             color: Colors.black,
//                           ),
//                           onPressed: () => Navigator.pop(context),
//                         ),
//                       ),
//                     ),

//                     Center(
//                       child: Container(
//                         margin: const EdgeInsets.symmetric(
//                           horizontal: 40,
//                           vertical: 80,
//                         ),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.white70, width: 2),
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                     ),

//                     Positioned(
//                       bottom: 40,
//                       left: 0,
//                       right: 0,
//                       child: GestureDetector(
//                         onTap:
//                             state is VideoProcessLoading
//                                 ? null
//                                 : _startOrStopRecording,
//                         child: Container(
//                           width: 72,
//                           height: 72,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             border: Border.all(color: Colors.white, width: 4),
//                             color:
//                                 state is VideoProcessLoading
//                                     ? Colors.grey
//                                     : (_isRecording
//                                         ? Colors.redAccent
//                                         : Colors.white),
//                           ),
//                           child:
//                               state is VideoProcessLoading
//                                   ? const Padding(
//                                     padding: EdgeInsets.all(16.0),
//                                     child: CircularProgressIndicator(
//                                       strokeWidth: 3,
//                                       color: Colors.black,
//                                     ),
//                                   )
//                                   : Icon(
//                                     _isRecording
//                                         ? Icons.stop
//                                         : Icons.fiber_manual_record,
//                                     color: Colors.black,
//                                     size: 28,
//                                   ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               } else {
//                 return const Center(child: CircularProgressIndicator());
//               }
//             },
//           ),
//         );
//       },
//     );
//   }
// }
