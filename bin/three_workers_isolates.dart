import 'dart:isolate';
import 'dart:async';

// The function that will run in each worker isolate
void workerEntry(SendPort mainSendPort) {
  final port = ReceivePort();
  // Send this worker's sendPort back to the main isolate
  mainSendPort.send(port.sendPort);

  // Listen for jobs
  port.listen((message) {
    final data = message[0] as int; // The job data
    final replyPort = message[1] as SendPort; // Where to send the result
    // Do the job (e.g., heavy computation)
    final result = data * 2;
    // Send result back
    replyPort.send(result);
  });
}

Future<void> main() async {
  final numberOfWorkers = 3;
  final jobs = List.generate(10, (i) => i + 1); // 10 jobs: [1..10]

  // Step 1: Spawn workers
  final workers = <SendPort>[];
  for (int i = 0; i < numberOfWorkers; i++) {
    final receivePort = ReceivePort();
    await Isolate.spawn(workerEntry, receivePort.sendPort);
    final workerSendPort = await receivePort.first as SendPort;
    workers.add(workerSendPort);
    receivePort.close(); // we don't need it anymore
  }

  // Step 2: Dispatch jobs round-robin to workers
  final results = <Future<int>>[];
  for (int i = 0; i < jobs.length; i++) {
    final worker = workers[i % numberOfWorkers]; // pick worker in round-robin
    final responsePort = ReceivePort();
    worker.send([jobs[i], responsePort.sendPort]);
    final resultFuture = responsePort.first.then((value) {
      responsePort.close(); // clean up
      return value as int;
    });
    results.add(resultFuture);
  }

  // Step 3: Collect all results
  final computed = await Future.wait(results);
  print('Results: $computed');
}
