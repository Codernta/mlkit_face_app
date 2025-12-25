import 'package:mlkit_face_app/features/face_detection/domain/entities/face_entity.dart';
import 'package:mlkit_face_app/features/face_detection/domain/repositories/face_detection_repository.dart';

class DetectFacesUseCase {
  final FaceDetectionRepository repository;


  DetectFacesUseCase(this.repository);


  Future<List<FaceEntity>> call(dynamic image) {
    return repository.detectFaces(image);
  }
}