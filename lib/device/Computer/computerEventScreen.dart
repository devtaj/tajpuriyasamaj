import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:appwrite/appwrite.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

const String databaseId = '687a157d0017023da2e5';
const String collectionId = '687a158b0002790c259d';
const String bucketId = '687a1566003182065964';

final Client client = Client()
  ..setEndpoint('https://fra.cloud.appwrite.io/v1')
  ..setProject('687a0f830016cd73dbfd');

final Databases database = Databases(client);
final Storage storage = Storage(client);

class ComputerEventScreen extends StatefulWidget {
  const ComputerEventScreen({super.key});

  @override
  State<ComputerEventScreen> createState() => _ComputerEventScreenState();
}

class _ComputerEventScreenState extends State<ComputerEventScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  Uint8List? _pickedImageBytes;
  String? _uploadedImageId;

  List documents = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchEvents();
  }

  Future<void> _fetchEvents() async {
    if (!mounted) return;
    setState(() => isLoading = true);
    try {
      final result = await database.listDocuments(
        databaseId: databaseId,
        collectionId: collectionId,
        queries: [Query.orderDesc('createdAt')],
      );
      if (!mounted) return;
      setState(() {
        documents = result.documents;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload image: $e')),
        );
      }
      return null;
    }
  }

  Future<void> _updateLikeStatus(String documentId, bool isLike) async {
    try {
      final doc = documents.firstWhere((d) => d.$id == documentId);
      final currentLikes = doc.data['likes'] ?? 0;
      final currentDislikes = doc.data['dislikes'] ?? 0;

      await database.updateDocument(
        databaseId: databaseId,
        collectionId: collectionId,
        documentId: documentId,
        data: {
          'likes': isLike ? currentLikes + 1 : currentLikes,
          'dislikes': !isLike ? currentDislikes + 1 : currentDislikes,
        },
      );
      await _fetchEvents();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update like status: $e')),
        );
      }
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
            Future<void> pickAndSetImage() async {
              final pickedFile = await _picker.pickImage(
                source: ImageSource.gallery,
                maxHeight: 1000,
                maxWidth: 1000,
                imageQuality: 85,
              );
              if (pickedFile != null) {
                final bytes = await pickedFile.readAsBytes();
                if (!mounted) return;
                setState(() {
                  setStateDialog(() {
                    _pickedImageBytes = bytes;
                  });
                });
              }
            }

            return AlertDialog(
              title: const Text('Add Blog'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.image),
                      label: const Text('Pick Cover Image'),
                      onPressed: pickAndSetImage,
                    ),
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(labelText: 'Blog Title'),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _contentController,
                      decoration: const InputDecoration(labelText: 'Content'),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 10),
                    if (_pickedImageBytes != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Image.memory(
                          _pickedImageBytes!,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text('*Note: Please only post accurate, truthful, and meaningful blogs. Otherwise, they will be deleted by the admin.',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.blue,
                        ),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _titleController.clear();
                    _contentController.clear();
                    setState(() {
                      _pickedImageBytes = null;
                      _uploadedImageId = null;
                    });
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final title = _titleController.text.trim();
                    final content = _contentController.text.trim();

                    if (title.isEmpty || content.isEmpty) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please fill in all fields')),
                        );
                      }
                      return;
                    }

                    try {
                      if (_pickedImageBytes != null) {
                        _uploadedImageId = await _uploadImage();
                      }

                      await database.createDocument(
                        databaseId: databaseId,
                        collectionId: collectionId,
                        documentId: ID.unique(),
                        data: {
                          'title': title,
                          'body': content,
                          'createdAt': DateTime.now().toIso8601String(),
                          'coverImageId': _uploadedImageId ?? '',
                          'likes': 0,
                          'dislikes': 0,
                        },
                      );

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Blog added successfully!')),
                        );
                        _titleController.clear();
                        _contentController.clear();
                        setState(() {
                          _pickedImageBytes = null;
                          _uploadedImageId = null;
                        });
                        Navigator.of(context).pop();
                        _fetchEvents();
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to add blog: $e')),
                        );
                      }
                    }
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
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: _showAddEventDialog,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Add Blog', style: TextStyle(color: Colors.white)),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : documents.isEmpty
                    ? const Center(child: Text('No blogs found.'))
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: MediaQuery.of(context).size.width / (2 * 650),
                          ),
                          itemCount: documents.length,
                          itemBuilder: (context, index) {
                            final doc = documents[index];
                            final coverId = doc.data['coverImageId'] as String? ?? '';
                            final title = doc.data['title'] as String? ?? 'No Title';
                            final body = doc.data['body'] as String? ?? 'No Content';
                            final createdAt = doc.data['createdAt'] as String?;
                            final likes = doc.data['likes'] ?? 0;
                            final dislikes = doc.data['dislikes'] ?? 0;

                            return Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (coverId.isNotEmpty)
                                    ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                                      child: Image.network(
                                        'https://fra.cloud.appwrite.io/v1/storage/buckets/$bucketId/files/$coverId/view?project=687a0f830016cd73dbfd',
                                        height: 280,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) => Container(
                                          height: 280,
                                          color: Colors.grey[300],
                                          child: const Icon(Icons.broken_image),
                                        ),
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return Container(
                                            height: 280,
                                            color: Colors.grey[300],
                                            child: const Center(child: CircularProgressIndicator()),
                                          );
                                        },
                                      ),
                                    )
                                  else
                                    Container(
                                      height: 280,
                                      width: double.infinity,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.image_not_supported),
                                    ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            title,
                                            style: GoogleFonts.average(
                                              fontSize: 48,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            body,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.average(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w300,
                                              color: Colors.black,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              IconButton(
                                                icon: const Icon(Icons.thumb_up),
                                                color: Colors.green,
                                                onPressed: () => _updateLikeStatus(doc.$id, true),
                                              ),
                                              Text('$likes'),
                                              const SizedBox(width: 8),
                                              IconButton(
                                                icon: const Icon(Icons.thumb_down),
                                                color: Colors.red,
                                                onPressed: () => _updateLikeStatus(doc.$id, false),
                                              ),
                                              Text('$dislikes'),
                                            ],
                                          ),
                                          const Spacer(),
                                          Text(
                                            createdAt != null
                                                ? DateTime.parse(createdAt).toLocal().toString().split('.')[0]
                                                : '',
                                            style: const TextStyle(fontSize: 14, color: Colors.grey),
                                          ),
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: TextButton(
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (_) => AlertDialog(
                                                    title: Text(title),
                                                    content: SingleChildScrollView(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          if (coverId.isNotEmpty)
                                                            Image.network(
                                                              'https://fra.cloud.appwrite.io/v1/storage/buckets/$bucketId/files/$coverId/view?project=687a0f830016cd73dbfd',
                                                              errorBuilder: (context, error, stackTrace) =>
                                                                  const Icon(Icons.broken_image),
                                                            ),
                                                          const SizedBox(height: 10),
                                                          Text(body),
                                                          const SizedBox(height: 10),
                                                          Row(
                                                            children: [
                                                              Icon(Icons.thumb_up, color: Colors.green),
                                                              const SizedBox(width: 4),
                                                              Text('$likes'),
                                                              const SizedBox(width: 16),
                                                              Icon(Icons.thumb_down, color: Colors.red),
                                                              const SizedBox(width: 4),
                                                              Text('$dislikes'),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () => Navigator.pop(context),
                                                        child: const Text("Close"),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                              child: Text(
                                                "Read more...",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: const Color.fromARGB(255, 182, 97, 66),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}