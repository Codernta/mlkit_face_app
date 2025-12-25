import 'package:mlkit_face_app/features/face_detection/domain/entities/face_entity.dart';

abstract class FaceDetectionRepository {
  Future<List<FaceEntity>> detectFaces(dynamic image);
}