class HifzProgressModel {
  final int currentPara;
  final String currentSurah;
  final int currentPage;
  final int currentLine; // 1 to 15
  final String sabaq;
  final String sabqi;
  final String manzil;
  final DateTime lastUpdated;

  HifzProgressModel({
    required this.currentPara,
    required this.currentSurah,
    required this.currentPage,
    required this.currentLine,
    required this.sabaq,
    required this.sabqi,
    required this.manzil,
    required this.lastUpdated,
  });

  factory HifzProgressModel.fromMap(Map<String, dynamic> map) {
    return HifzProgressModel(
      currentPara: map['currentPara'],
      currentSurah: map['currentSurah'],
      currentPage: map['currentPage'],
      currentLine: map['currentLine'],
      sabaq: map['sabaq'],
      sabqi: map['sabqi'],
      manzil: map['manzil'],
      lastUpdated: DateTime.parse(map['lastUpdated']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'currentPara': currentPara,
      'currentSurah': currentSurah,
      'currentPage': currentPage,
      'currentLine': currentLine,
      'sabaq': sabaq,
      'sabqi': sabqi,
      'manzil': manzil,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  HifzProgressModel copyWith({
    int? currentPara,
    String? currentSurah,
    int? currentPage,
    int? currentLine,
    String? sabaq,
    String? sabqi,
    String? manzil,
    DateTime? lastUpdated,
  }) {
    return HifzProgressModel(
      currentPara: currentPara ?? this.currentPara,
      currentSurah: currentSurah ?? this.currentSurah,
      currentPage: currentPage ?? this.currentPage,
      currentLine: currentLine ?? this.currentLine,
      sabaq: sabaq ?? this.sabaq,
      sabqi: sabqi ?? this.sabqi,
      manzil: manzil ?? this.manzil,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
