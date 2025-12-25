import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:mlkit_face_app/features/face_detection/domain/entities/face_entity.dart';

class FaceDetectorDataSource {
  final FaceDetector _detector = FaceDetector(
    options: FaceDetectorOptions(
      enableContours: true,
      enableLandmarks: true,
    ),
  );


  Future<List<FaceEntity>> detect(InputImage image) async {
    final faces = await _detector.processImage(image);


    return faces.map((face) {
      final box = face.boundingBox;
      return FaceEntity(
        left: box.left,
        top: box.top,
        right: box.right,
        bottom: box.bottom,
      );
    }).toList();
  }
}