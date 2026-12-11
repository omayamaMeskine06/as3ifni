import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/first_aid_data.dart';
import '../data/first_aid_db.dart';
import '../data/models/first_aid_guide.dart';
import '../data/first_aid_translations_ar.dart';



/// Everything the First Aid list screen needs to draw itself.
class FirstAidState {
  final List<FirstAidGuide> guides; // the already filtered guides 
  final String query; // text in the search bar
  final GuideCategory? category; // null = "All"
  final Set<String> completedKeys; // ids of guides who are completed (with tick mark)

  const FirstAidState({
    required this.guides,
    this.query = '',
    this.category,
    this.completedKeys = const {},
  });

  FirstAidState copyWith({
    List<FirstAidGuide>? guides,
    String? query,
    GuideCategory? category,
    bool clearCategory = false, // true = go back to "All"
    Set<String>? completedKeys,
  }) =>
      FirstAidState(
        guides: guides ?? this.guides,
        query: query ?? this.query,
        category: clearCategory ? null : (category ?? this.category),
        completedKeys: completedKeys ?? this.completedKeys,
      );
}

class FirstAidCubit extends Cubit<FirstAidState> {
  FirstAidCubit() : super(const FirstAidState(guides: firstAidGuides));

  /// Reads  from db the finishedGuides
  Future<void> loadCompleted() async {
    final keys = await FirstAidDB.instance.getCompletedKeys();
    if (!isClosed) emit(state.copyWith(completedKeys: keys));
  }

  // Called by the search bar on every letter
  void search(String text) => _apply(text, state.category);

  // Called by the chips (null = All)
  void selectCategory(GuideCategory? category) =>
      _apply(state.query, category);

   bool _matchesSearch(FirstAidGuide g, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final ar = guideTextsAr[g.id];
    return g.title.toLowerCase().contains(q) ||
        g.description.toLowerCase().contains(q) ||
        (ar != null && (ar.title.contains(q) || ar.description.contains(q)));
  }

  bool _matchesCategory(FirstAidGuide g, GuideCategory? category) =>
      category == null || g.category == category;

  void _apply(String query, GuideCategory? category) {
    final filtered = firstAidGuides
        .where((g) =>
            _matchesSearch(g, query) && _matchesCategory(g, category))
        .toList();
    emit(state.copyWith(
      guides: filtered,
      query: query,
      category: category,
      clearCategory: category == null,
    ));
  }
}