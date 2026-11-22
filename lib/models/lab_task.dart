class LabTask {
  final String id;
  final String title;
  final String patternLayer;
  final bool isCompleted;

  const LabTask({
    required this.id,
    required this.title,
    required this.patternLayer,
    this.isCompleted = false,
  });

  LabTask copyWith({bool? isCompleted}) {
    return LabTask(
      id: id,
      title: title,
      patternLayer: patternLayer,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}