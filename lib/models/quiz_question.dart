class QuizQuestion{
    final int id;
    final String category;
    final String difficulty;
    final String question;
    final List<String> options;
    final int correctIndex;
    

    const QuizQuestion({
        required this.id,
        required this.category,
        required this.difficulty,
        required this.question,
        required this.options,
        required this.correctIndex,

    });


}