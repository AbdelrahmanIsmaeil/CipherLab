class  PlayFairCipher {
  static String cleanText(String input) {
    return input
        .toUpperCase()
        .replaceAll('J', 'I')
        .replaceAll(RegExp(r'[^A-Z]'), '');
  }

  static List<String> buildMatrix(String keyword) {
    final String alphabet = 'ABCDEFGHIKLMNOPQRSTUVWXYZ';
    final List<String> cells = [];
    for (final String ch in (cleanText(keyword) + alphabet).split('')) {
      if (!cells.contains(ch)) {
        cells.add(ch);
      }
    }
    return cells;
  }

  static List<String> makeEncryptPairs(String text) {
    final List<String> pairs = [];
    int i = 0;
    while (i < text.length) {
      final String a = text[i];
      final String filler = a == 'X' ? 'Q' : 'X';
      if (i + 1 >= text.length) {
        pairs.add(a + filler);
        i += 1;
      } else if (text[i + 1] == a) {
        pairs.add(a + filler);
        i += 1;
      } else {
        pairs.add(a + text[i + 1]);
        i += 2;
      }
    }
    return pairs;
  }

  static List<String> makeDecryptPairs(String text) {
    final List<String> pairs = [];
    for (int i = 0; i + 1 < text.length; i += 2) {
      pairs.add(text.substring(i, i + 2));
    }
    return pairs;
  }

  static String transformPair(String pair, List<String> cells, int step) {
    final int indexA = cells.indexOf(pair[0]);
    final int indexB = cells.indexOf(pair[1]);
    final int rowA = indexA ~/ 5;
    final int colA = indexA % 5;
    final int rowB = indexB ~/ 5;
    final int colB = indexB % 5;

    if (rowA == rowB) {
      return cells[rowA * 5 + (colA + step + 5) % 5] +
          cells[rowB * 5 + (colB + step + 5) % 5];
    }
    if (colA == colB) {
      return cells[((rowA + step + 5) % 5) * 5 + colA] +
          cells[((rowB + step + 5) % 5) * 5 + colB];
    }
    return cells[rowA * 5 + colB] + cells[rowB * 5 + colA];
  }

  static String encrypt(String text, String keyword) {
    final List<String> cells = buildMatrix(keyword);
    final List<String> pairs = makeEncryptPairs(cleanText(text));
    return pairs.map((pair) => transformPair(pair, cells, 1)).join();
  }

  static String decrypt(String text, String keyword) {
    final List<String> cells = buildMatrix(keyword);
    final List<String> pairs = makeDecryptPairs(cleanText(text));
    return pairs.map((pair) => transformPair(pair, cells, -1)).join();
  }
}