import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'article_model.dart';
import 'detail_page.dart';
import 'favorites_page.dart';
import 'notifications_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  List<Article> articles = [];
  bool isLoading = true;
  String currentCategory = 'All';

  final PageController _pageController = PageController();
  final List<String> categories = ['All', 'SpaceX', 'NASA', 'Science'];
  final List<String> _titles = ["SpaceNews", "Favorite", "Notifikasi", "Profile"];
  final List<IconData> _icons = [Icons.rocket_launch_rounded, Icons.favorite_rounded, Icons.notifications_rounded, Icons.person_rounded];

  @override
  void initState() {
    super.initState();
    fetchArticles('All');
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> fetchArticles(String category) async {
    setState(() => isLoading = true);
    String url = 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';
    if (category != 'All') url += '&search=${category.toLowerCase()}';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body)['results'];
        setState(() {
          articles = data.map((json) => Article.fromJson(json)).toList();
          currentCategory = category;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isProfilePage = _selectedIndex == 3;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: isProfilePage
          ? null 
          : PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF3F51B5),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
                  boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 15, offset: Offset(0, 5))],
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    child: Row(
                      children: [
                        Icon(_icons[_selectedIndex], color: Colors.white, size: 30),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _titles[_selectedIndex],
                            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      body: _selectedIndex == 0
          ? (isLoading ? const Center(child: CircularProgressIndicator()) : _buildDashboard())
          : (_selectedIndex == 1 ? const FavoritesPage() : (_selectedIndex == 2 ? const NotificationsPage() : const ProfilePage())),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedItemColor: const Color(0xFF3F51B5),
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_rounded), label: "Favorite"),
            BottomNavigationBarItem(icon: Icon(Icons.notifications_rounded), label: "Notifikasi"),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboard() {
    final topArticles = articles.take(5).toList();
    final remainingArticles = articles.skip(5).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Text("Featured News", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          
          SizedBox(
            height: 250,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: topArticles.length,
                  itemBuilder: (context, index) {
                    final article = topArticles[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(article: article))),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          image: DecorationImage(image: NetworkImage(article.imageUrl), fit: BoxFit.cover),
                          boxShadow: [const BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            gradient: const LinearGradient(colors: [Colors.black54, Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                          ),
                          alignment: Alignment.bottomLeft,
                          padding: const EdgeInsets.all(20),
                          child: Text(article.title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold), maxLines: 2),
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  left: 20, top: 100,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut),
                  ),
                ),
                Positioned(
                  right: 20, top: 100,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                    onPressed: () => _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((cat) {
                  final isSelected = currentCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      selectedColor: const Color(0xFF3F51B5),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.bold),
                      onSelected: (selected) { if (selected) fetchArticles(cat); },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
            itemCount: remainingArticles.length,
            itemBuilder: (context, index) {
              final article = remainingArticles[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(article: article))),
                  child: Row(
                    children: [
                      ClipRRect(borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)), child: Image.network(article.imageUrl, height: 100, width: 100, fit: BoxFit.cover)),
                      Expanded(child: Padding(padding: const EdgeInsets.all(12.0), child: Text(article.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis))),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}