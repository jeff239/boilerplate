class SampleService {
  int calls = 0;
  String doWork() {
    calls++;
    return 'work#$calls';
  }
}
