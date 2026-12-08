import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/profile_image.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});


  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 3,
        child: Column(
          children: [
            _profileHeader(context),
            const TabBar(
              labelColor: FB_PRIMARY,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(icon: Icon(Icons.article_outlined), text: 'Posts'),
                Tab(icon: Icon(Icons.person_outline), text: 'About'),
                Tab(icon: Icon(Icons.photo_library_outlined), text: 'Photos'),
              ],
            ),
            const Expanded(
              child: TabBarView(children: [_PostsTab(), _AboutTab(), _PhotosTab()]),
            ),
          ],
        ),
      );

  Widget _profileHeader(BuildContext context) => Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: FB_LIGHT_PRIMARY,
              child: ClipOval(
                child: SizedBox.expand(
                  child: const ProfileImage(source: 'assets/images/formal_picture.jpg'),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text('Alonzo Torres', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Mobile programming student', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _Count(value: '1,250', label: 'Followers'),
                SizedBox(width: 30),
                _Count(value: '620', label: 'Following'),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                label: 'Edit profile',
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile details can be customized in profile_screen.dart.')),
                ),
              ),
            ),
          ],
        ),
      );
}

class _Count extends StatelessWidget {
  const _Count({required this.value, required this.label});
  final String value;
  final String label;
  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: const TextStyle(color: Colors.black54)),
        ],
      );
}

class _PostsTab extends StatelessWidget {
  const _PostsTab();
  static const _posts = <PostCard>[
    PostCard(
      userName: 'Alonzo Torres',
      postContent: 'Kapalit palit ba ako?',
      numOfLikes: 999,
      date: '2 hrs ago',
      userAvatar: 'assets/images/formal_picture.jpg',
    ),
    PostCard(
      userName: 'Alonzo Torres',
      postContent: 'Another day, another opportunity to create something.',
      numOfLikes: 567,
      date: '2 days ago',
      userAvatar: 'assets/images/formal_picture.jpg',
    ),
  ];
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.only(top: 4, bottom: 8),
        children: _posts,
      );
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          Card(child: ListTile(leading: Icon(Icons.school, color: FB_PRIMARY), title: Text('Education'), subtitle: Text('Mobile programming student'))),
          Card(child: ListTile(leading: Icon(Icons.location_on, color: FB_PRIMARY), title: Text('Location'), subtitle: Text('Add your city or hometown'))),
          Card(child: ListTile(leading: Icon(Icons.favorite, color: FB_PRIMARY), title: Text('Interests'), subtitle: Text('Technology, learning, and friends'))),
          Card(child: ListTile(leading: Icon(Icons.info_outline, color: FB_PRIMARY), title: Text('About me'), subtitle: Text('Update these sample details to tell people about yourself.'))),
        ],
      );
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();
  static const _photos = [
    'assets/images/formal_picture.jpg',
    'assets/images/shaq.webp',
    'assets/images/shaq1.webp',
    'assets/images/formal_picture.jpg',
    'assets/images/shaq1.webp',
    'assets/images/shaq.webp',
  ];
  @override
  Widget build(BuildContext context) => GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _photos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
        ),
        itemBuilder: (context, index) => ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: ProfileImage(source: _photos[index]),
        ),
      );
}
