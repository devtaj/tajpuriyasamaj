import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart';

// Appwrite config
const String databaseId = '687a157d0017023da2e5';
const String collectionId = '687b2a5400176734c2c8';
const String bucketId = '687a1566003182065964';

final Client client = Client()
  ..setEndpoint('https://fra.cloud.appwrite.io/v1')
  ..setProject('687a0f830016cd73dbfd');

final Databases database = Databases(client);
final Storage storage = Storage(client);

class PhonetMemberShipScreen extends StatefulWidget {
  const PhonetMemberShipScreen({super.key});

  @override
  State<PhonetMemberShipScreen> createState() => _PhonetMemberShipScreenState();
}

class _PhonetMemberShipScreenState extends State<PhonetMemberShipScreen> {
  final ImagePicker _picker = ImagePicker();

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final ageController = TextEditingController();

  Uint8List? _pickedImageBytes;
  String? _uploadedImageId;
  bool isLoading = false;

  List<Document> members = [];

  final List<Map<String, dynamic>> boardMembers = [
    {
      'name': 'Sima Tajpuriya',
      'profileImage': 'lib/assets/images/sima.jpg',
      'role': 'President',
    },
    {
      'name': 'Renuka Tajpuriya',
      'profileImage': 'lib/assets/images/renuka.jpeg',
      'role': 'Vice President',
    },
    {
      'name': 'Ram Tajpuriya',
      'profileImage': 'lib/assets/images/ramdai.jpg',
      'role': 'Advisor',
    },
    {
      'name': 'Dev Tajpuriya',
      'profileImage': 'lib/assets/images/devtajpuriya.jpg',
      'role': 'IT Head',
    },

    // {
    //   'name': '.............. Tajpuriya',
    //   'profileImage': 'lib/assets/images/placeholderimage.jpg',
    //   'role': 'Vice President',
    // },
    // {
    //   'name': '.............. Tajpuriya',
    //   'profileImage': 'lib/assets/images/placeholderimage.jpg',
    //   'role': 'Treasurer',
    // },
    // {
    //   'name': '.............. Tajpuriya',
    //   'profileImage': 'lib/assets/images/placeholderimage.jpg',
    //   'role': 'Secretary',
    // },
    // {
    //   'name': '.............. Tajpuriya',
    //   'profileImage': 'lib/assets/images/placeholderimage.jpg',
    //   'role': 'Member',
    // },
    // {
    //   'name': '.............. Tajpuriya',
    //   'profileImage': 'lib/assets/images/placeholderimage.jpg',
    //   'role': 'Member',
    // },
    // {
    //   'name': '.............. Tajpuriya',
    //   'profileImage': 'lib/assets/images/placeholderimage.jpg',
    //   'role': 'Member',
    // },
   
    
  ];

  @override
  void initState() {
    super.initState();
    _fetchMembers();
  }

  Future<void> _fetchMembers() async {
    try {
      final result = await database.listDocuments(
        databaseId: databaseId,
        collectionId: collectionId,
        queries: [Query.orderDesc('createdAt')],
      );
      setState(() {
        members = result.documents;
      });
    } catch (e) {
      debugPrint('Fetch error: $e');
    }
  }

  Future<String?> _uploadImage() async {
    if (_pickedImageBytes == null) return null;
    try {
      final file = await storage.createFile(
        bucketId: bucketId,
        fileId: ID.unique(),
        file: InputFile.fromBytes(
          bytes: _pickedImageBytes!,
          filename: 'member_${DateTime.now().millisecondsSinceEpoch}.jpg',
        ),
      );
      return file.$id;
    } catch (e) {
      debugPrint('Upload error: $e');
      return null;
    }
  }

  void _showAddMemberDialog() {
    _pickedImageBytes = null;
    _uploadedImageId = null;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            Future<void> pickImage() async {
              final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
              if (pickedFile != null) {
                final bytes = await pickedFile.readAsBytes();
                setStateDialog(() {
                  _pickedImageBytes = bytes;
                });
              }
            }

            return AlertDialog(
              title: const Text('Join Membership'),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: pickImage,
                      icon: const Icon(Icons.image),
                      label: const Text('Pick Profile Photo'),
                    ),
                    if (_pickedImageBytes != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Image.memory(_pickedImageBytes!, height: 120),
                      ),
                    TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
                    TextField(controller: addressController, decoration: const InputDecoration(labelText: 'Address')),
                    TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone')),
                    TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
                    TextField(controller: ageController, decoration: const InputDecoration(labelText: 'Age')),
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () async {
                    final name = nameController.text.trim();
                    final address = addressController.text.trim();
                    final phone = phoneController.text.trim();
                    final email = emailController.text.trim();
                    final age = ageController.text.trim();

                    if ([name, address, phone, email, age].any((field) => field.isEmpty)) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
                      return;
                    }

                    _uploadedImageId = await _uploadImage();

                    try {
                      await database.createDocument(
                        databaseId: databaseId,
                        collectionId: collectionId,
                        documentId: ID.unique(),
                        data: {
                          'name': name,
                          'address': address,
                          'phone': phone,
                          'email': email,
                          'age': age,
                          'createdAt': DateTime.now().toIso8601String(),
                          'profileImageId': _uploadedImageId ?? '',
                        },
                      );

                      Navigator.pop(context);
                      nameController.clear();
                      addressController.clear();
                      phoneController.clear();
                      emailController.clear();
                      ageController.clear();
                      _fetchMembers();

                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Member added successfully')));
                    } catch (e) {
                      debugPrint('Document error: $e');
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to add member')));
                    }
                  },
                  child: const Text('Submit'),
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
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: ElevatedButton.icon(
                      onPressed: _showAddMemberDialog,
                      icon: const Icon(Icons.person_add,color: Colors.white,),
                      label: const Text('Become a Member',style: TextStyle(
                        color: Colors.white
                      ),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('Board Members', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const Text('if someone want to be our board member, Please contact devtaj.official@gmail.com',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 12),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: boardMembers.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (context, index) {
                      final board = boardMembers[index];
                      return Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.asset(
                                  board['profileImage'],
                                  height: 60,
                                  width: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),
                             
                              Text(board['name'],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Text(board['role'] ?? 'Board Member',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  const Text('General Members', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  members.isEmpty
                      ? const Center(child: Text('No members found'))
                      : SizedBox(
                          height: MediaQuery.of(context).size.height * 0.8,
                          child: GridView.builder(
                            itemCount: members.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.9,
                            ),
                            itemBuilder: (context, index) {
                              final doc = members[index];
                              final name = doc.data['name'] ?? '';
                              final role = 'Member';
                              final imgId = doc.data['profileImageId'] ?? '';

                              return Card(
                                elevation: 3,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Column(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: imgId.isNotEmpty
                                            ? Image.network(
                                                'https://fra.cloud.appwrite.io/v1/storage/buckets/$bucketId/files/$imgId/view?project=687a0f830016cd73dbfd',
                                                height: 60,
                                                width: 60,
                                                fit: BoxFit.cover,
                                              )
                                            : const Icon(Icons.person, size: 55),
                                      ),
                                    
                                      Text(name,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis),
                                      const SizedBox(height: 4),
                                      Text(role, style: const TextStyle(color: Colors.grey, fontSize: 9)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ],
              ),
            ),
    );
  }
}
