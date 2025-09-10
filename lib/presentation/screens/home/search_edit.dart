import 'package:flutter/material.dart';



// Separate Widget for clarity
class _SearchEngineListingCard extends StatefulWidget {
  const _SearchEngineListingCard();

  @override
  State<_SearchEngineListingCard> createState() => _SearchEngineListingCardState();
}

class _SearchEngineListingCardState extends State<_SearchEngineListingCard> {
  bool _isEditing = false;

  // Controllers for the fields
  final TextEditingController _pageTitleController = TextEditingController();
  final TextEditingController _metaDescController = TextEditingController();
  final TextEditingController _urlHandleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row with edit button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Search engine listing',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  _isEditing = !_isEditing; // toggle edit mode
                });
              },
              icon: Icon(_isEditing ? Icons.check : Icons.edit, color: Colors.blue),
            )
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Add a title and description to see how this product might appear in a search engine listing',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
        const SizedBox(height: 16),

        if (_isEditing) ...[
          const Text(
            "Page title",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _pageTitleController,
            decoration: InputDecoration(
              hintText: "Enter page title",
              border: OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Meta description",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _metaDescController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Enter meta description",
              border: OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "URL handle",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _urlHandleController,
            decoration: InputDecoration(
              hintText: "Enter URL handle",
              border: OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            ),
          ),
        ] else ...[
          // Display only view mode text
          const SizedBox(height: 12),
          Text(
            _pageTitleController.text.isEmpty ? "Page title not set" : _pageTitleController.text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Text(
            _metaDescController.text.isEmpty ? "Meta description not set" : _metaDescController.text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Text(
            _urlHandleController.text.isEmpty ? "URL handle not set" : _urlHandleController.text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ]
      ],
    );
  }
}
