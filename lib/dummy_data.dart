import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:faker/faker.dart';

class DummyData {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Faker _faker = Faker();

  Future<void> addDummyPosts() async {
    final postsCollection = _firestore.collection('posts');
    final existingPosts = await postsCollection.limit(1).get();
    if (existingPosts.docs.isNotEmpty) {
      print('Posts collection is not empty, skipping dummy data.');
      return;
    }

    final List<Map<String, dynamic>> posts = [
      {
        'text': 'My code is compiling without errors. I am now more scared than I was before.',
        'username': _faker.internet.userName(),
        'userEmail': _faker.internet.email(),
        'createdAt': Timestamp.now(),
      },
      {
        'text': 'To the student who submitted their assignment as a .zip bomb: we need to talk.',
        'username': 'Prof. Al Gorithm',
        'userEmail': 'prof.algo@university.edu',
        'createdAt': Timestamp.fromMillisecondsSinceEpoch(
            Timestamp.now().millisecondsSinceEpoch - 60000 * 5, // 5 mins ago
        ),
      },
      {
        'text': 'Remember, the deadline is at midnight. Not 12:01 AM. I will not accept late submissions. Not even from you, Kevin.',
        'username': 'Dr. Deadline',
        'userEmail': 'dr.deadline@university.edu',
        'createdAt': Timestamp.fromMillisecondsSinceEpoch(
            Timestamp.now().millisecondsSinceEpoch - 60000 * 30, // 30 mins ago
        ),
      },
      {
        'text': 'This is a group project, not a \'you-do-all-the-work\' project.',
        'username': _faker.internet.userName(),
        'userEmail': _faker.internet.email(),
        'createdAt': Timestamp.fromMillisecondsSinceEpoch(
            Timestamp.now().millisecondsSinceEpoch - 60000 * 60 * 2, // 2 hours ago
        ),
      },
    ];

    for (var post in posts) {
      await postsCollection.add(post);
    }
    print('Added dummy posts to Firestore.');
  }

  Future<void> addDummyMarketplaceItems() async {
    final itemsCollection = _firestore.collection('items');
    final existingItems = await itemsCollection.limit(1).get();
    if (existingItems.docs.isNotEmpty) {
      print('Items collection is not empty, skipping dummy data.');
      return;
    }

    final List<Map<String, dynamic>> items = [
      {
        'name': 'Slightly Used Brain Cells',
        'description': 'Only used for one semester of organic chemistry. Some burnout, but still functional.',
        'contact': 'Send help.',
        'userEmail': _faker.internet.email(),
        'createdAt': Timestamp.now(),
      },
      {
        'name': 'Textbook, 5th Edition',
        'description': 'Required for the course. The professor wrote it. The 6th edition just came out, making this one obsolete. My condolences.',
        'contact': 'I accept payment in tears or coffee.',
        'userEmail': _faker.internet.email(),
        'createdAt': Timestamp.fromMillisecondsSinceEpoch(
            Timestamp.now().millisecondsSinceEpoch - 60000 * 15, // 15 mins ago
        ),
      },
    ];

    for (var item in items) {
      await itemsCollection.add(item);
    }
    print('Added dummy marketplace items to Firestore.');
  }

  Future<void> populateAll() async {
    print('Populating dummy data...');
    await addDummyPosts();
    await addDummyMarketplaceItems();
    print('Dummy data population complete.');
  }
}
