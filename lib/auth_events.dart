import "dart:async";

class AuthRequired {
  final String? event;

  const AuthRequired([this.event]);
}

//Use when need to communicate from network to app / you can trace specific event in main app and do or undo action based on network event

class AppEvents {
  final String? event;

  const AppEvents([this.event]);
}

final _authEvents = StreamController<Object>.broadcast();
Stream<Object> get authEvents => _authEvents.stream;

void triggerAuthEvents([String? event]) {
  _authEvents.add(AuthRequired(event));
}
