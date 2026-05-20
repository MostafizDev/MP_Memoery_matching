class MemoryCard {
  final int id;
  final String imagePath;
  final String pairId;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.id,
    required this.imagePath,
    required this.pairId,
    this.isFlipped = false,
    this.isMatched = false,
  });

  MemoryCard copyWith({
    bool? isFlipped,
    bool? isMatched,
  }) {
    return MemoryCard(
      id: id,
      imagePath: imagePath,
      pairId: pairId,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}
