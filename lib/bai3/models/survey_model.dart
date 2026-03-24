class SurveyModel {
  List<String> selectedInterests;
  String satisfactionLevel;
  String additionalNotes;

  SurveyModel({
    List<String>? selectedInterests,
    this.satisfactionLevel = 'Hài lòng (Satisfied)',
    this.additionalNotes = '',
  }) : selectedInterests = selectedInterests ?? [];
}