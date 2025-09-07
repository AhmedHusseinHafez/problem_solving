import 'dart:isolate';

void backgroundTask(SendPort mainAddress) {
  // 1 - Handshake
  final backgroundTaskAddress = ReceivePort();
  mainAddress.send(backgroundTaskAddress.sendPort);

  // 2 - work on job
  backgroundTaskAddress.listen((message) {
    final data = message[0] as int;
    final replyPort = message[1] as SendPort;
    final res = data * 2;
    replyPort.send(res);

    // If this worker is one-shot, we can close after sending:
    backgroundTaskAddress.close();

    // Optional: exit the isolate if no more work is needed
    Isolate.exit();
  });
}

Future<void> main() async {
  // 1 - Handshake
  final receivePort = ReceivePort();
  await Isolate.spawn(backgroundTask, receivePort.sendPort);
  final backgroundTaskAddress = await receivePort.first as SendPort;

  // 2 -  No longer need the handshake receivePort
  receivePort.close();

  // 3 - Create a port to receive the response
  final responsePort = ReceivePort();

  // 4 - Send data and the reply port
  backgroundTaskAddress.send([42, responsePort.sendPort]);

  // 5 - Wait for the result
  final result = await responsePort.first;
  print('Got result from isolate: $result'); // Expected: 84

  // 6 - Close the response port — we’re done with it
  responsePort.close();

  // If you plan to reuse the worker, don't kill it here.
  // But if you want to clean everything up:
  // (Needs to keep a reference to the Isolate object returned by Isolate.spawn)
  // isolate.kill(priority: Isolate.immediate);
}
