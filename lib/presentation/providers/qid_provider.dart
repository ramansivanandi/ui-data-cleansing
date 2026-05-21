import 'package:flutter_riverpod/flutter_riverpod.dart';

class QidState {
  final bool frontCaptured;
  final bool backCaptured;

  const QidState({this.frontCaptured = false, this.backCaptured = false});

  QidState copyWith({bool? frontCaptured, bool? backCaptured}) => QidState(
        frontCaptured: frontCaptured ?? this.frontCaptured,
        backCaptured: backCaptured ?? this.backCaptured,
      );
}

class QidNotifier extends StateNotifier<QidState> {
  QidNotifier() : super(const QidState());

  void captureFront() => state = state.copyWith(frontCaptured: true);
  void captureBack() => state = state.copyWith(backCaptured: true);
  void reset() => state = const QidState();
}

final qidNotifierProvider = StateNotifierProvider<QidNotifier, QidState>(
  (_) => QidNotifier(),
);
