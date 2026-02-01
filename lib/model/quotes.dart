class Quotes {
  List<Quote> quotes = [];

  Quotes({required this.quotes});

  Quotes.fromJson(Map<String, dynamic> json) {
    json['quotes'].forEach((e) => quotes.add(Quote.fromJson(e)));
  }
}

class Quote {
  final int? id;
  final String? author;
  final String? quote;

  Quote({this.id, this.quote, this.author});

  factory Quote.fromJson(Map<String, dynamic> json) =>
      Quote(id: json['id'], quote: json['quote'], author: json['author']);
}
