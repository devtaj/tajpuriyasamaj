// Note: Ensure your collection in Appwrite has 'likeCount' and 'dislikeCount' integer fields.

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:appwrite/appwrite.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String databaseId = '687a157d0017023da2e5';
const String collectionId = '687a158b0002790c259d';
const String bucketId = '687a1566003182065964';

final Client client = Client()
  ..setEndpoint('https://fra.cloud.appwrite.io/v1')
  ..setProject('687a0f830016cd73dbfd');

final Databases database = Databases(client);
final Storage storage = Storage(client);

class PhoneBlogScreen extends StatefulWidget {
  const PhoneBlogScreen({super.key});

  @override
  State<PhoneBlogScreen> createState() => _PhoneBlogScreenState();
}

class _PhoneBlogScreenState extends State<PhoneBlogScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  Uint8List? _pickedImageBytes;
  String? _uploadedImageId;

  List documents = [];
  bool isLoading = true;

  Set<String> likedBlogs = {};
  Set<String> dislikedBlogs = {};

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _fetchEvents();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      likedBlogs = prefs.getStringList('likedBlogs')?.toSet() ?? {};
      dislikedBlogs = prefs.getStringList('dislikedBlogs')?.toSet() ?? {};
    });
  }

  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('likedBlogs', likedBlogs.toList());
    await prefs.setStringList('dislikedBlogs', dislikedBlogs.toList());
  }

  Future<void> _toggleLike(String blogId, int currentLikes, int currentDislikes) async {
    final isLiked = likedBlogs.contains(blogId);
    setState(() {
      if (isLiked) {
        likedBlogs.remove(blogId);
        currentLikes--;
      } else {
        likedBlogs.add(blogId);
        dislikedBlogs.remove(blogId);
        currentLikes++;
        if (dislikedBlogs.contains(blogId)) currentDislikes--;
      }
    });
    await _savePreferences();
    await _updateLikeDislikeCount(blogId, currentLikes, currentDislikes);
  }

  Future<void> _toggleDislike(String blogId, int currentLikes, int currentDislikes) async {
    final isDisliked = dislikedBlogs.contains(blogId);
    setState(() {
      if (isDisliked) {
        dislikedBlogs.remove(blogId);
        currentDislikes--;
      } else {
        dislikedBlogs.add(blogId);
        likedBlogs.remove(blogId);
        currentDislikes++;
        if (likedBlogs.contains(blogId)) currentLikes--;
      }
    });
    await _savePreferences();
    await _updateLikeDislikeCount(blogId, currentLikes, currentDislikes);
  }

  Future<void> _updateLikeDislikeCount(String blogId, int likes, int dislikes) async {
    try {
      await database.updateDocument(
        databaseId: databaseId,
        collectionId: collectionId,
        documentId: blogId,
        data: {
          'likeCount': likes,
          'dislikeCount': dislikes,
        },
      );
    } catch (e) {
      debugPrint('Failed to update like/dislike: $e');
    }
  }

  Future<void> _fetchEvents() async {
    setState(() => isLoading = true);
    try {
      final result = await database.listDocuments(
        databaseId: databaseId,
        collectionId: collectionId,
        queries: [Query.orderDesc('createdAt')],
      );
      setState(() {
        documents = result.documents;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch events: $e')),
      );
    }
  }

  Future<String?> _uploadImage() async {
    if (_pickedImageBytes == null) return null;
    try {
      final uploadedFile = await storage.createFile(
        bucketId: bucketId,
        fileId: ID.unique(),
        file: InputFile.fromBytes(
          bytes: _pickedImageBytes!,
          filename: 'upload_${DateTime.now().millisecondsSinceEpoch}.jpg',
        ),
      );
      return uploadedFile.$id;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Image upload failed: $e')),
      );
      return null;
    }
  }

  void _showAddEventDialog() {
    setState(() {
      _pickedImageBytes = null;
      _uploadedImageId = null;
    });
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('Add Blog'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.image),
                      label: const Text('Pick Image'),
                      onPressed: () async {
                        final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                        if (pickedFile != null) {
                          final bytes = await pickedFile.readAsBytes();
                          setState(() {
                            setStateDialog(() => _pickedImageBytes = bytes);
                          });
                        }
                      },
                    ),
                    TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Title')),
                    TextField(controller: _contentController, decoration: const InputDecoration(labelText: 'Content'), maxLines: 3),
                    if (_pickedImageBytes != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Image.memory(_pickedImageBytes!, height: 100),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _titleController.clear();
                    _contentController.clear();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final title = _titleController.text.trim();
                    final content = _contentController.text.trim();
                    if (title.isEmpty || content.isEmpty) return;
                    _uploadedImageId = await _uploadImage();
                    await database.createDocument(
                      databaseId: databaseId,
                      collectionId: collectionId,
                      documentId: ID.unique(),
                      data: {
                        'title': title,
                        'body': content,
                        'createdAt': DateTime.now().toIso8601String(),
                        'coverImageId': _uploadedImageId ?? '',
                        'likeCount': 0,
                        'dislikeCount': 0,
                      },
                    );
                    _titleController.clear();
                    _contentController.clear();
                    Navigator.of(context).pop();
                    _fetchEvents();
                  },
                  child: const Text('Post'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(8),
            child: ElevatedButton.icon(
              onPressed: _showAddEventDialog,
              icon: const Icon(Icons.add),
              label: const Text('Add Blog'),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: documents.length,
                    itemBuilder: (context, index) {
                      final doc = documents[index];
                      final blogId = doc.$id;
                      final title = doc.data['title'] ?? 'No Title';
                      final content = doc.data['body'] ?? 'No Content';
                      final coverId = doc.data['coverImageId'] ?? '';
                      final likeCount = doc.data['likeCount'] ?? 0;
                      final dislikeCount = doc.data['dislikeCount'] ?? 0;

                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (coverId.isNotEmpty)
                              Image.network(
                                'https://fra.cloud.appwrite.io/v1/storage/buckets/$bucketId/files/$coverId/view?project=687a0f830016cd73dbfd',
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 5),
                                  Text(content, maxLines: 2, overflow: TextOverflow.ellipsis),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(Icons.thumb_up,
                                            color: likedBlogs.contains(blogId) ? Colors.green : Colors.grey),
                                        onPressed: () => _toggleLike(blogId, likeCount, dislikeCount),
                                      ),
                                      Text('$likeCount'),
                                      IconButton(
                                        icon: Icon(Icons.thumb_down,
                                            color: dislikedBlogs.contains(blogId) ? Colors.red : Colors.grey),
                                        onPressed: () => _toggleDislike(blogId, likeCount, dislikeCount),
                                      ),
                                      Text('$dislikeCount'),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
