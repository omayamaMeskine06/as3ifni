import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/first_aid_db.dart';
import '../data/models/first_aid_guide.dart';

class GuideState {
  final int index; // current step (0 )
  final bool finished; // becomes true after "Finish guide" is saved

  const GuideState({this.index = 0, this.finished = false});

  GuideState copyWith({int? index, bool? finished}) => GuideState(
        index: index ?? this.index,
        finished: finished ?? this.finished,
      );
}

class GuideCubit extends Cubit<GuideState> {
  final FirstAidGuide guide;
  Future<void> _saveQueue = Future.value();
  bool _finishing = false;

  GuideCubit(this.guide) : super(const GuideState());

  int get total => guide.steps.length;

  /// Next step or finish checkkin
  void next() {
    if (state.index >= total - 1) {
      finish();
    } else {
      _goTo(state.index + 1);
    }
  }

  void previous() {
    if (state.index > 0) _goTo(state.index - 1);
  }
  void _goTo(int i) {
    emit(state.copyWith(index: i)); // the screen updates 
    _save(i); // the database catches up in the background
  }

  /// scren can close if completed or not, but the db is updated with the last step
  Future<void> finish() async {
    if (_finishing) return; // ignores double taps
    _finishing = true;
    await _save(total - 1, completed: true);
    if (!isClosed) emit(state.copyWith(finished: true));
  }
  Future<void> _save(int step, {bool completed = false}) {
    _saveQueue = _saveQueue.then((_) => FirstAidDB.instance.saveProgress(
          guideKey: guide.id,
          title: guide.title,
          lastStep: step,
          completed: completed,
        ));
    return _saveQueue;
  }
}