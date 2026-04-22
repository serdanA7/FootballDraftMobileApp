import 'dart:async';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'api_service.dart'; // To get the base URL

class WebSocketService {
  late StompClient client;
  final _connectionStatusController = StreamController<bool>.broadcast();
  final _updateController = StreamController<void>.broadcast();

  Stream<bool> get connectionStatusStream => _connectionStatusController.stream;
  Stream<void> get updateStream => _updateController.stream;

  void activate() {
    // Convert http://... to ws://... and append /ws
    // Handling localhost/10.0.2.2 logic from ApiService
    String wsUrl = ApiService.baseUrl.replaceFirst('http', 'ws') + '/ws';

    client = StompClient(
      config: StompConfig(
        url: wsUrl,
        onConnect: onConnect,
        onWebSocketError: (dynamic error) => print('WS Error: $error'),
        onDisconnect: (frame) => _connectionStatusController.add(false),
      ),
    );

    client.activate();
  }

  void onConnect(StompFrame frame) {
    _connectionStatusController.add(true);
    print('Connected to WebSocket!');
    
    // Subscribe to /topic/drafts
    client.subscribe(
      destination: '/topic/drafts',
      callback: (frame) {
        print('Received WebSocket Message: ${frame.body}');
        // Trigger an update
        _updateController.add(null);
      },
    );
  }

  void deactivate() {
    client.deactivate();
  }
}
