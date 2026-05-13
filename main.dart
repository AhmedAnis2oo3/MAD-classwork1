/// Name: Ahmed Anis
/// Roll Number: 2380223

void main() {
  List<String> sentences = [
    "this is a test this is",
    "hello hello world",
    "dart is fun fun fun"
  ];

  for (int i = 0; i < sentences.length; i++) {
    String line = sentences[i];

    List<String> words = line.split(" ");
    Map<String, int> freq = {};

    for (String word in words) {
      freq[word] = (freq[word] ?? 0) + 1;
    }

    int maxFreq = 0;
    for (var count in freq.values) {
      if (count > maxFreq) {
        maxFreq = count;
      }
    }

    List<String> result = [];
    freq.forEach((word, count) {
      if (count == maxFreq) {
        result.add(word);
      }
    });

    print('$result (appears in line ${i + 1})');
  }
}