# Chainly App - Detection Feature Documentation

## Overview
The Detection feature is an advanced AI-powered quality control system that analyzes production line videos to detect defects and scan QR codes. This feature provides real-time quality assurance through computer vision and machine learning technologies.

## Architecture

### Project Structure
```
lib/feature/Detection/
├── data/
│   ├── models/
│   │   ├── product_lines/
│   │   │   └── product_line_model.dart
│   │   ├── reports/
│   │   │   └── report_mode.dart
│   │   └── video_process/
│   │       ├── video_download_reponse.dart
│   │       ├── video_processing_reponse.dart
│   │       └── video_upload_response.dart
│   ├── repos/
│   │   └── video_analysis_repo.dart
│   └── services/
├── logic/
│   └── cubit/
│       ├── product_line/
│       ├── report/
│       └── video_analysis/
│           ├── video_analysis_cubit.dart
│           └── video_analysis_state.dart
└── presentation/
    ├── screens/
    └── widgets/
```

## Data Models

### VideoProcessingStatus
Represents the real-time status of video processing:

```dart
class VideoProcessingStatus {
  final String status;
  final double progress;
  final String currentStage;
  final int totalDefectDetections;
  final int totalQrFound;
  final int uniqueQrSaved;
  final String outputVideoPath;
  final String videoPath;
  final String videoUrl;
  final String resultsUrl;
}
```

**Key Properties:**
- `status`: Current processing state (processing, completed, error)
- `progress`: Processing progress percentage (0-100)
- `currentStage`: Detailed stage description
- `totalDefectDetections`: Number of defects found
- `totalQrFound`: Total QR codes detected
- `uniqueQrSaved`: Unique QR codes processed
- `outputVideoPath`: Path to processed video
- `resultsUrl`: URL to analysis results

### Report
Represents a quality control report:

```dart
class Report {
  final int id;
  final String videoName;
  final String videoUrl;
  final String date;
  final bool isDefected;
  final double defectRate;
  final String sessionId;
  final ProductLine productionLine;
}
```

**Key Properties:**
- `isDefected`: Whether defects were found
- `defectRate`: Percentage of defective items
- `sessionId`: Unique processing session identifier
- `productionLine`: Associated production line

### ReportsResponse
Handles paginated reports with metadata:

```dart
class ReportsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Report> items;
}
```

## State Management

### VideoAnalysisCubit
The main controller for video analysis operations using BLoC pattern.

**Key Properties:**
- `_currentSessionId`: Tracks current analysis session
- `productionLineId`: Associated production line identifier

#### Core Methods:

##### `analyzeVideo(File videoFile)`
Initiates the complete video analysis workflow:

```dart
Future<void> analyzeVideo(File videoFile) async {
  try {
    emit(VideoAnalysisUploading());
    
    // Step 1: Upload video
    final uploadResponse = await _repository.uploadVideo(videoFile);
    _currentSessionId = uploadResponse.sessionId;
    
    // Step 2: Poll for processing status
    await _pollProcessingStatus(uploadResponse.sessionId);
  } catch (e) {
    emit(VideoAnalysisError('Failed to start analysis: ${e.toString()}'));
  }
}
```

##### `_pollProcessingStatus(String sessionId)`
Continuously monitors processing progress:

```dart
Future<void> _pollProcessingStatus(String sessionId) async {
  while (true) {
    final status = await _repository.getProcessingStatus(sessionId);
    
    if (status.hasError) {
      emit(VideoAnalysisError('Processing failed: ${status.currentStage}'));
      return;
    }
    
    if (status.isCompleted) {
      await _downloadProcessedVideo(sessionId, status);
      return;
    }
    
    emit(VideoAnalysisProcessing(status));
    await Future.delayed(const Duration(seconds: 3));
  }
}
```

##### `_downloadProcessedVideo(String sessionId, VideoProcessingStatus finalStatus)`
Downloads the processed video with analysis results.

### State Management Flow

**States:**
- `VideoAnalysisInitial`: Initial state
- `VideoAnalysisUploading`: Video upload in progress
- `VideoAnalysisProcessing`: AI analysis in progress
- `VideoAnalysisCompleted`: Analysis completed successfully
- `VideoAnalysisError`: Error occurred during process

## Features

### 1. Video Upload & Processing
- **Multi-format Support**: Accepts various video formats
- **Progress Tracking**: Real-time upload progress
- **Session Management**: Unique session IDs for tracking

### 2. AI-Powered Analysis
- **Defect Detection**: Computer vision-based quality control
- **QR Code Recognition**: Automatic barcode/QR scanning
- **Progress Monitoring**: Real-time processing updates
- **Statistical Analysis**: Defect rate calculations

### 3. Quality Control Reports
- **Comprehensive Reports**: Detailed analysis results
- **Historical Data**: Previous inspection records
- **Production Line Integration**: Line-specific analytics
- **Export Capabilities**: Results download and sharing

### 4. Real-time Monitoring
- **Live Progress**: Processing status updates
- **Stage Tracking**: Detailed processing phases
- **Error Handling**: Comprehensive error reporting
- **Recovery Mechanisms**: Robust failure handling

## Processing Workflow

### 1. Video Upload Phase
```
User selects video → Upload initiation → Progress tracking → Session ID generation
```

### 2. AI Analysis Phase
```
Video preprocessing → Defect detection → QR code scanning → Statistical analysis
```

### 3. Results Generation
```
Analysis completion → Report generation → Video processing → Results download
```

### 4. Status Polling
```
Continuous monitoring → Progress updates → Error detection → Completion notification
```

## Technical Implementation

### Polling Strategy
- **Interval**: 3-second polling intervals
- **Error Handling**: Automatic retry mechanisms
- **Timeout Management**: Configurable timeout periods
- **State Preservation**: Maintains session across polls

### Video Processing Pipeline
1. **Upload**: Secure file transfer to processing servers
2. **Preprocessing**: Video format optimization
3. **AI Analysis**: Computer vision processing
4. **QR Detection**: Barcode recognition algorithms
5. **Post-processing**: Results compilation
6. **Download**: Processed video retrieval

### Error Handling
- **Network Errors**: Connection failure recovery
- **Processing Errors**: AI model error handling
- **Timeout Management**: Long-running process monitoring
- **User Feedback**: Clear error messaging

## Performance Optimizations

1. **Asynchronous Processing**: Non-blocking operations
2. **Progress Tracking**: User engagement during processing
3. **Session Management**: Efficient resource utilization
4. **Caching**: Results caching for performance
5. **Memory Management**: Efficient video handling

## Integration Points

### Backend Services
- **Video Upload API**: Secure file transfer
- **Processing Engine**: AI model integration
- **Status API**: Real-time progress monitoring
- **Results API**: Analysis data retrieval

### Production Line Integration
- **Line Assignment**: Video-to-line mapping
- **Historical Analytics**: Long-term quality trends
- **Report Generation**: Automated documentation

## Usage Example

```dart
// Initialize cubit with production line
final videoAnalysisCubit = VideoAnalysisCubit(
  repository,
  productionLineId: 123
);

// Start video analysis
final videoFile = File('path/to/video.mp4');
await videoAnalysisCubit.analyzeVideo(videoFile);

// Listen to state changes
BlocBuilder<VideoAnalysisCubit, VideoAnalysisState>(
  builder: (context, state) {
    if (state is VideoAnalysisProcessing) {
      return ProgressIndicator(progress: state.status.progress);
    } else if (state is VideoAnalysisCompleted) {
      return ResultsView(report: state.report);
    }
    return InitialView();
  },
);
```

## Best Practices

1. **Session Management**: Always track session IDs
2. **Error Handling**: Implement comprehensive error recovery
3. **User Feedback**: Provide clear progress indicators
4. **Resource Management**: Properly dispose of video files
5. **Network Resilience**: Handle connectivity issues gracefully

This Detection feature provides businesses with advanced AI-powered quality control capabilities, ensuring product quality through automated video analysis and defect detection.