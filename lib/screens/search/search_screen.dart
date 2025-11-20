import 'package:bl_verse/screens/filter/filter_screen.dart';
import 'package:flutter/material.dart';
import 'widgets/search_result_card.dart';

class SearchScreen extends StatefulWidget {
  final String initialQuery;

  const SearchScreen({super.key, this.initialQuery = ""});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController _searchController;
  String _query = "";

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
    _query = widget.initialQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Custom Search Bar Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Search Input
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.grey),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              autofocus: true,
                              onChanged: (value) {
                                setState(() {
                                  _query = value;
                                });
                              },
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: "Encuentra un título",
                                hintStyle: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),
                          if (_query.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                setState(() {
                                  _query = "";
                                });
                              },
                              child: const Icon(
                                Icons.cancel,
                                color: Colors.grey,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Filter Button
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FilterScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white, // Or maybe transparent?
                        borderRadius: BorderRadius.circular(12),
                        // border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Icon(
                        Icons.tune_rounded,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Results List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  SearchResultCard(
                    title: "Marea baja en el crepúsculo",
                    author: "Editorial, Euja",
                    image: "https://i.pravatar.cc/300?img=10", // Placeholder
                    rating: 4.5,
                    status: "EN EMISIÓN",
                    tags: const ["Manwha", "60 cap"],
                  ),
                  SearchResultCard(
                    title: "Love is an Illusion!",
                    author: "Editorial, Fargo",
                    image: "https://i.pravatar.cc/300?img=12", // Placeholder
                    rating: 4.3,
                    status: "FINALIZADO",
                    tags: const ["Manga", "40 cap"],
                  ),
                  SearchResultCard(
                    title: "Heartstopper",
                    author: "Alice Oseman",
                    image: "https://i.pravatar.cc/300?img=15", // Placeholder
                    rating: 4.2,
                    status: "PAUSA",
                    tags: const ["Comic", "Vol 3"],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
