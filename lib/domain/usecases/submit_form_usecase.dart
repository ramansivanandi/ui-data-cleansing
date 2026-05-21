import '../repositories/form_repository.dart';

class SubmitFormUseCase {
  final FormRepository _repository;
  const SubmitFormUseCase(this._repository);

  Future<bool> call(String formType, Map<String, dynamic> data) =>
      _repository.submitForm(formType, data);
}
