  /*
  import 'dart:io';
  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:firebase_auth/firebase_auth.dart';
  import 'package:firebase_storage/firebase_storage.dart';
  import 'package:flutter/material.dart';
  import 'package:image_picker/image_picker.dart';



  class CompleteMandalProfileScreen extends StatefulWidget {
    const CompleteMandalProfileScreen({super.key});

    @override
    State<CompleteMandalProfileScreen> createState() =>
        _CompleteMandalProfileScreenState();

  }
    class _CompleteMandalProfileScreenState
      extends State<CompleteMandalProfileScreen> {

    final _formKey = GlobalKey<FormState>();

    bool isLoading = false;

    File? logoImage;

    String logoUrl = "";

    final picker = ImagePicker();

    final mandalNameController =
        TextEditingController();

    final registrationController =
        TextEditingController();

    final yearController =
        TextEditingController();

    final mobileController =
        TextEditingController();

    final addressController =
        TextEditingController();

    final cityController =
        TextEditingController();

    final districtController =
        TextEditingController();

    final stateController =
        TextEditingController();

    final pincodeController =
        TextEditingController();

    final presidentController =
        TextEditingController();

    final secretaryController =
        TextEditingController();

    final treasurerController =
        TextEditingController();

    final descriptionController =
        TextEditingController();

    
  
  Future<void> pickLogo() async {

    final pickedImage =
        await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedImage == null) return;

    setState(() {
      logoImage = File(pickedImage.path);
    });
  }

  Future<void> uploadLogo() async {

    if (logoImage == null) return;

    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    final ref = FirebaseStorage.instance
        .ref()
        .child("mandal_logos")
        .child("$uid.png");

    await ref.putFile(logoImage!);

    logoUrl =
        await ref.getDownloadURL();


    
  }


  

    Future<void> saveProfile() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (logoImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please upload Mandal Logo"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      await uploadLogo();

      print("Logo URL: $logoUrl");

      final uid =
          FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection("mandals")
          .doc(uid)
          .set({

        "profileCompleted": true,

        "mandalName":
            mandalNameController.text.trim(),

        "registrationNumber":
            registrationController.text.trim(),

        "establishmentYear":
            yearController.text.trim(),

        "mobile":
            mobileController.text.trim(),

        "address":
            addressController.text.trim(),

        "city":
            cityController.text.trim(),

        "district":
            districtController.text.trim(),

        "state":
            stateController.text.trim(),

        "pincode":
            pincodeController.text.trim(),

        "president":
            presidentController.text.trim(),

        "secretary":
            secretaryController.text.trim(),

        "treasurer":
            treasurerController.text.trim(),

        "description":
            descriptionController.text.trim(),

        "logo": logoUrl,

        "updatedAt":
            FieldValue.serverTimestamp(),

      }, SetOptions(merge: true));

      setState(() {
        isLoading = false;
      });

      if (!mounted) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) {
          return AlertDialog(
            icon: const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 60,
            ),
            title: const Text(
              "Profile Completed",
            ),
            content: const Text(
              "Your Mandal Profile has been saved successfully.",
            ),
            actions: [

              ElevatedButton(
                onPressed: () {

                  Navigator.pop(context);

                  Navigator.pushReplacementNamed(
                    context,
                    "/dashboard",
                  );
                },
                child: const Text("Continue"),
              ),
            ],
          );
        },
      );

    } catch (e) {

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }


  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Complete Mandal Profile",
        ),
      ),

      body: Form(
        key: _formKey,

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              //--------------------------------
              // Logo
              //--------------------------------

              GestureDetector(
                onTap: pickLogo,

                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.grey.shade300,

                  backgroundImage:
                      logoImage != null
                          ? FileImage(logoImage!)
                          : null,

                  child: logoImage == null
                      ? const Icon(
                          Icons.camera_alt,
                          size: 40,
                        )
                      : null,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Upload Mandal Logo",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              //--------------------------------
              // Basic Information
              //--------------------------------

              Card(
                elevation: 3,

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Basic Information",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            mandalNameController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Mandal Name",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            registrationController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Registration Number",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            yearController,

                        keyboardType:
                            TextInputType.number,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Establishment Year",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              //--------------------------------
              // Contact
              //--------------------------------

              Card(
                elevation: 3,

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Contact Information",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            mobileController,

                        keyboardType:
                            TextInputType.phone,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Mobile Number",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            addressController,

                        maxLines: 3,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Address",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            cityController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "City",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            districtController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "District",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            stateController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "State",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            pincodeController,

                        keyboardType:
                            TextInputType.number,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Pincode",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              //--------------------------------
              // Office Bearers
              //--------------------------------

              Card(
                elevation: 3,

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Office Bearers",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            presidentController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "President",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            secretaryController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Secretary",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            treasurerController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Treasurer",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              //--------------------------------
              // Description
              //--------------------------------

              Card(
                elevation: 3,

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    children: [

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "About Mandal",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextFormField(
                        controller:
                            descriptionController,

                        maxLines: 5,

                        decoration:
                            const InputDecoration(
                          labelText:
                              "Description",
                          border:
                              OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  icon:
                      const Icon(Icons.save),

                  label: isLoading
      ? const SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 2,
          ),
        )
      : const Text(
          "Complete Profile",
        ),

                  onPressed: saveProfile,
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
*/