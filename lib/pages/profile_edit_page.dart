import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileEditPage extends StatefulWidget {
  final String name;
  final String username;
  final String email;     // private field
  final String password;  // private field
  final double weight;
  final double height;
  final String? profileImagePath;

  final Function({
    required String username,
    required double weight,
    required double height,
    required String? profileImagePath,
  }) onProfileUpdated;

  ProfileEditPage({
    required this.name,
    required this.username,
    required this.email,
    required this.password,
    required this.weight,
    required this.height,
    this.profileImagePath,
    required this.onProfileUpdated,
  });

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfileEditPage> {
  File? _profileImageFile;

  @override
  void initState() {
    super.initState();
    if (widget.profileImagePath != null) {
      _profileImageFile = File(widget.profileImagePath!);
    }
  }

  Future<void> _openEditModal() async {
    String updatedUsername = widget.username;
    double updatedWeight = widget.weight;
    double updatedHeight = widget.height;
    File? updatedProfileImage = _profileImageFile;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Edit Profile",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),

                  // Change profile photo
                  GestureDetector(
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      final XFile? image = await picker.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (image != null) {
                        setModalState(() {
                          updatedProfileImage = File(image.path);
                        });
                      }
                    },
                    child: CircleAvatar(
                      radius: 45,
                      backgroundImage: updatedProfileImage != null
                          ? FileImage(updatedProfileImage!)
                          : AssetImage("assets/default_avatar.png")
                              as ImageProvider,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text("Tap to change photo"),

                  SizedBox(height: 20),

                  // Editable username
                  TextField(
                    decoration: InputDecoration(labelText: "Username"),
                    controller:
                        TextEditingController(text: updatedUsername),
                    onChanged: (value) => updatedUsername = value,
                  ),

                  SizedBox(height: 10),

                  // Editable weight
                  TextField(
                    decoration: InputDecoration(labelText: "Weight (kg)"),
                    keyboardType: TextInputType.number,
                    controller: TextEditingController(
                        text: updatedWeight.toString()),
                    onChanged: (value) =>
                        updatedWeight = double.tryParse(value) ?? widget.weight,
                  ),

                  SizedBox(height: 10),

                  // Editable height
                  TextField(
                    decoration: InputDecoration(labelText: "Height (cm)"),
                    keyboardType: TextInputType.number,
                    controller: TextEditingController(
                        text: updatedHeight.toString()),
                    onChanged: (value) =>
                        updatedHeight = double.tryParse(value) ?? widget.height,
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);

                      widget.onProfileUpdated(
                        username: updatedUsername,
                        weight: updatedWeight,
                        height: updatedHeight,
                        profileImagePath:
                            updatedProfileImage?.path ??
                                widget.profileImagePath,
                      );

                      setState(() {
                        _profileImageFile = updatedProfileImage;
                      });
                    },
                    child: Text("Save Changes"),
                  ),
                  SizedBox(height: 20),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _infoTile(String label, String value,
      {bool private = false}) {
    return ListTile(
      title: Text(label),
      subtitle: Text(
        private ? "Private" : value,
        style: TextStyle(
          color: private ? Colors.grey : Colors.black,
        ),
      ),
      trailing: private ? Icon(Icons.lock, size: 18) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: _profileImageFile != null
                  ? FileImage(_profileImageFile!)
                  : AssetImage("assets/default_avatar.png")
                      as ImageProvider,
            ),
          ),
          SizedBox(height: 20),

          _infoTile("Name", widget.name),
          _infoTile("Username", widget.username),
          _infoTile("Email", widget.email, private: true),
          _infoTile("Password", "********", private: true),
          _infoTile("Weight", "${widget.weight} kg"),
          _infoTile("Height", "${widget.height} cm"),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _openEditModal,
            child: Text("Edit Profile"),
          ),
        ],
      ),
    );
  }
}
