import 'dart:async';

import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily News")),
      body: Column(
        children: [
          SizedBox(height: 20),
          SearchBar(
            backgroundColor: WidgetStatePropertyAll(Colors.blue),
            hintText: 'Serch by cat  ',
            leading: const Icon(Icons.search),
            onChanged: (value) => Placeholder(),
          ),
        ],
      ),
    );
  }
}
