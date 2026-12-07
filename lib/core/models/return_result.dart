// A function that returns void tells the UI nothing.
// A function that returns bool tells it *that* something failed, not *what*.
// So every write returns one of these.
class ReturnResult {
  final bool state;
  final String message;

  ReturnResult({required this.state, required this.message});
}
