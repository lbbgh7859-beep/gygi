import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  bool _isFlashOn = false;
  bool _isFrontCamera = false;
  int _selectedFilterIndex = 0;

  final List<String> _filters = [
    'بدون فلتر',
    'كلاسيكي',
    'أبيض وأسود',
    'سيبيا',
    'فينتج',
    'دافئ',
    'بارد',
  ];

  final List<String> _effects = [
    'بدون تأثير',
    'تأثير الجمال',
    'تنعيم البشرة',
    'تكبير العيون',
    'تصغير الوجه',
  ];

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        _controller = CameraController(
          _cameras![_isFrontCamera ? 1 : 0],
          ResolutionPreset.high,
        );
        await _controller!.initialize();
        if (mounted) {
          setState(() {});
        }
      }
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _toggleRecording() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    try {
      if (_isRecording) {
        final video = await _controller!.stopVideoRecording();
        setState(() {
          _isRecording = false;
        });
        // TODO: Process and save video
        print('Video saved: ${video.path}');
      } else {
        await _controller!.startVideoRecording();
        setState(() {
          _isRecording = true;
        });
      }
    } catch (e) {
      print('Error recording video: $e');
    }
  }

  void _switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;

    setState(() {
      _isFrontCamera = !_isFrontCamera;
    });

    await _controller?.dispose();
    _controller = CameraController(
      _cameras![_isFrontCamera ? 1 : 0],
      ResolutionPreset.high,
    );
    await _controller!.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  void _toggleFlash() async {
    if (_controller == null) return;

    try {
      setState(() {
        _isFlashOn = !_isFlashOn;
      });
      await _controller!.setFlashMode(
        _isFlashOn ? FlashMode.torch : FlashMode.off,
      );
    } catch (e) {
      print('Error toggling flash: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Camera Preview
          Positioned.fill(
            child: CameraPreview(_controller!),
          ),

          // Top Controls
          Positioned(
            top: MediaQuery.of(context).padding.top + AppDimensions.paddingM,
            left: AppDimensions.paddingM,
            right: AppDimensions.paddingM,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Close Button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: AppDimensions.iconM,
                    ),
                  ),
                ),

                // Flash Button
                GestureDetector(
                  onTap: _toggleFlash,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isFlashOn ? Icons.flash_on : Icons.flash_off,
                      color: _isFlashOn ? AppColors.primary : Colors.white,
                      size: AppDimensions.iconM,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Side Effects Panel
          Positioned(
            right: AppDimensions.paddingM,
            top: MediaQuery.of(context).size.height * 0.3,
            child: Column(
              children: [
                // Beauty Effects
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingS),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.face_retouching_natural,
                        color: Colors.white,
                        size: AppDimensions.iconL,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'جمال',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppDimensions.paddingM),

                // Filters
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingS),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.filter,
                        color: Colors.white,
                        size: AppDimensions.iconL,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'فلاتر',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppDimensions.paddingM),

                // Speed Control
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingS),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.speed,
                        color: Colors.white,
                        size: AppDimensions.iconL,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'سرعة',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Controls
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + AppDimensions.paddingL,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // Filters Row
                Container(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
                    itemCount: _filters.length,
                    itemBuilder: (context, index) {
                      final isSelected = index == _selectedFilterIndex;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedFilterIndex = index;
                          });
                        },
                        child: Container(
                          width: 60,
                          margin: const EdgeInsets.only(right: AppDimensions.paddingS),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isSelected ? AppColors.primary : Colors.transparent,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.grey,
                                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _filters[index],
                                style: TextStyle(
                                  color: isSelected ? AppColors.primary : Colors.white,
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: AppDimensions.paddingL),

                // Recording Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Gallery Button
                    GestureDetector(
                      onTap: () {
                        // Open gallery
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                        ),
                        child: const Icon(
                          Icons.photo_library,
                          color: Colors.white,
                          size: AppDimensions.iconL,
                        ),
                      ),
                    ),

                    // Record Button
                    GestureDetector(
                      onTap: _toggleRecording,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: _isRecording ? AppColors.error : AppColors.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 4,
                          ),
                        ),
                        child: Icon(
                          _isRecording ? Icons.stop : Icons.videocam,
                          color: Colors.white,
                          size: AppDimensions.iconXL,
                        ),
                      ),
                    ),

                    // Switch Camera Button
                    GestureDetector(
                      onTap: _switchCamera,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                        ),
                        child: const Icon(
                          Icons.flip_camera_ios,
                          color: Colors.white,
                          size: AppDimensions.iconL,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Recording Indicator
          if (_isRecording)
            Positioned(
              top: MediaQuery.of(context).padding.top + AppDimensions.paddingL,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                    vertical: AppDimensions.paddingS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.fiber_manual_record,
                        color: Colors.white,
                        size: 12,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'جاري التسجيل...',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}