import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'article_model.dart';

class DetailPage extends StatefulWidget {
  final Article article;
  const DetailPage({super.key, required this.article});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkIfFavorite();
  }

  Future<void> _checkIfFavorite() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('favorites')
        .where('title', isEqualTo: widget.article.title)
        .get();
    
    if (mounted) {
      setState(() => isFavorite = snapshot.docs.isNotEmpty);
    }
  }

  Future<void> _toggleFavorite() async {
    final collection = FirebaseFirestore.instance.collection('favorites');
    final query = await collection.where('title', isEqualTo: widget.article.title).get();

    if (isFavorite) {
      await query.docs.first.reference.delete();
      if (mounted) {
        setState(() => isFavorite = false);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Dihapus dari Favorit")));
      }
    } else {
      await collection.add({
        'title': widget.article.title,
        'imageUrl': widget.article.imageUrl,
        'timestamp': FieldValue.serverTimestamp(),
      });
      if (mounted) {
        setState(() => isFavorite = true);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Ditambahkan ke Favorit!")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
            child: IconButton(
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? Colors.redAccent : Colors.white),
              onPressed: _toggleFavorite,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
              child: Image.network(
                widget.article.imageUrl, 
                width: double.infinity, 
                height: 350, 
                fit: BoxFit.cover
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Space News", 
                    style: TextStyle(color: const Color(0xFF3F51B5), fontWeight: FontWeight.bold, letterSpacing: 1.2)
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.article.title, 
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.3)
                  ),
                  const SizedBox(height: 20),
                  Divider(color: Colors.grey[200], thickness: 1.5),
                  const SizedBox(height: 20),
                  Text(
                    widget.article.content, 
                    style: TextStyle(fontSize: 16, color: Colors.grey[800], height: 1.6)
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}