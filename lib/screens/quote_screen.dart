
import 'package:flutter/material.dart';
import '../services/qoute_services.dart';
import 'components/quote_card.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  String quote = '';
  String author = '';
  bool isLoading = true;

  final QuoteService _quoteService = QuoteService();

  @override
  void initState() {
    super.initState();
    fetchQuote();
  }

  Future<void> fetchQuote() async {
    setState(() {
      isLoading = true;
    });

    try {
      final result = await _quoteService.fetchRandomQuote();
      setState(() {
        quote = result.text;
        author = result.author;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        quote = 'Failed to load quote. Please try again.';
        author = 'Error';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Random Quote Generator',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[800],
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        color: Colors.blueGrey[50],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              QuoteCard(
                quote: quote,
                author: author,
                isLoading: isLoading,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: fetchQuote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey[800],
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'New Quote',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}