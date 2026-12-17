import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'dart:io';
//import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';



class MandalInformationScreen extends StatefulWidget {
  const MandalInformationScreen({super.key});

  @override
  State<MandalInformationScreen> createState() =>
      _MandalInformationScreenState();
}

class _MandalInformationScreenState
    extends State<MandalInformationScreen> {

  final _formKey = GlobalKey<FormState>();

  final mandalNameController =
      TextEditingController();  

  final addressController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final TextEditingController openingBalanceController =
    TextEditingController();

  bool isLoading = true;
  bool isSaving = false;

  String createdDate = "";

  File? logoImage;

  //String? logoUrl;
  String? logoBase64;

  final ImagePicker picker = ImagePicker();


  @override
  void initState() {
    super.initState();
    loadMandalInformation();
  }

  //----------------------------------------------------------
  // Load Mandal Information
  //----------------------------------------------------------
/*
  Future<void> loadMandalInformation() async {

    try {  */
    Future<void> loadMandalInformation() async {

  final connectivityResult = await Connectivity().checkConnectivity();

  if (connectivityResult.contains(ConnectivityResult.none)) {

    if (mounted) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "No internet connection. Please check your network.",
          ),
        ),
      );
    }

    return;
  }

  try {



      final uid =
          FirebaseAuth.instance.currentUser!.uid;

      final doc = await FirebaseFirestore.instance
          .collection("mandals")
          .doc(uid)
          .get();

      if (doc.exists) {

        final data = doc.data()!;

        mandalNameController.text =
            data["mandalName"] ?? "";

        addressController.text =
            data["address"] ?? "";

        emailController.text =
            data["email"] ?? "";
        
        openingBalanceController.text =
    data["openingBalance"]?.toString() ?? "0";
        
       // logoUrl = data["logoUrl"];

        logoBase64 = data["logoImage"];



/*
        if (data["createdAt"] != null) {

          Timestamp timestamp =
              data["createdAt"];

          DateTime date =
              timestamp.toDate();

          createdDate =
              "${date.day}/${date.month}/${date.year}";
        }*/

        if (data["createdAt"] != null) {

  final createdAt = data["createdAt"];

  if (createdAt is Timestamp) {

    final date = createdAt.toDate();

    createdDate =
        "${date.day}/${date.month}/${date.year}";

  } else if (createdAt is String) {

    createdDate = createdAt;

  }

}



      }

      setState(() {
        isLoading = false;
      });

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

Future<void> removeLogo() async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Remove Logo"),
      content: const Text(
        "Are you sure you want to remove the Mandal logo?",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Remove"),
        ),
      ],
    ),
  );

  if (confirm != true) return;

  setState(() {
    logoImage = null;
    logoBase64 = null;
  });
}
Future<void> pickLogo() async {

  final XFile? image = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 80,
  );

  if (image == null) return;

  setState(() {
    logoImage = File(image.path);
  });
}

/*
Future<String?> uploadLogo() async {

  if (logoImage == null) {
    return logoUrl;
  }

  try {

    final uid = FirebaseAuth.instance.currentUser!.uid;

    final ref = FirebaseStorage.instance
        .ref()
        .child("mandal_logos")
        .child("$uid.png");

    await ref.putFile(logoImage!);

    return await ref.getDownloadURL();

  } catch (e) {

    if (mounted) {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text(e.toString()),
        ),

      );

    }

    return null;

  }

}
  
  
  */
  //----------------------------------------------------------
// Update Mandal Information
//----------------------------------------------------------

bool isValidMandalName(String name) {
  final regex = RegExp(r'^[A-Za-z ]+$');
  return regex.hasMatch(name.trim());
}

Future<void> updateMandalInformation() async {

  if (_formKey.currentState!.validate() == false) {
    return;
  }

  final connectivityResult = await Connectivity().checkConnectivity();

if (connectivityResult.contains(ConnectivityResult.none)) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "No internet connection. Please check your network.",
      ),
    ),
  );
  return;
}


  setState(() {
    isSaving = true;
  });

  try {

    final uid = FirebaseAuth.instance.currentUser!.uid;

    //final uploadedLogoUrl = await uploadLogo();

    String? imageString;

if (logoImage != null) {

  final bytes = await logoImage!.readAsBytes();

  imageString = base64Encode(bytes);

} else {

  imageString = logoBase64;

}

debugPrint("Logo String Null? : ${imageString == null}");
debugPrint("Logo Length : ${imageString?.length}");
    await FirebaseFirestore.instance
        .collection("mandals")
        .doc(uid)
        .update({

      "mandalName":
          mandalNameController.text.trim(),

      "address":
          addressController.text.trim(),

        "logoImage":
          imageString,
      
      "openingBalance":
    double.tryParse(
      openingBalanceController.text.trim(),
    ) ??
    0,
      
      //"logoUrl":
         // uploadedLogoUrl,

    }).timeout(
      const Duration(seconds: 10),
    );
    setState(() {
  logoBase64 = imageString;
});

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(

        content: Text(
          "Mandal Information Updated Successfully",
        ),

        backgroundColor: Colors.green,

      ),

    );

  /*} catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(
        content: Text(e.toString()),
      ),

    );

  } */
 }on TimeoutException {

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        "No internet connection. Please check your network.",
      ),
    ),
  );

} on FirebaseException catch (e) {

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        e.message ?? "Failed to update profile.",
      ),
    ),
  );
}


  //setState(() {
    //isSaving = false;
  //});

  if (mounted) {
  setState(() {
    isSaving = false;
  });
}
}

//----------------------------------------------------------
// UI
//----------------------------------------------------------

@override
Widget build(BuildContext context) {

  if (isLoading) {

    return const Scaffold(

      body: Center(
        child: CircularProgressIndicator(),
      ),

    );

  }

  return Scaffold(

    appBar: AppBar(

      title: const Text(
        "Mandal Information",
      ),

      backgroundColor: Colors.deepOrange,
      foregroundColor: Colors.white,

    ),

    body: SingleChildScrollView(

      padding: const EdgeInsets.all(20),

      child: Form(

        key: _formKey,

        child: Column(

          children: [
            /*

            const CircleAvatar(

              radius: 45,

              backgroundColor: Colors.orange,

              child: Icon(

                Icons.temple_hindu,

                size: 45,

                color: Colors.white,

              ),

            ),
            */
         //   GestureDetector(

 // onTap: pickLogo,
/*
  child: CircleAvatar(

    radius: 50,

    backgroundColor: Colors.orange.shade100,

    /* backgroundImage:
        logoImage != null
            ? FileImage(logoImage!)
            : null,
    */
    backgroundImage: logoImage != null
    ? FileImage(logoImage!)
    : (logoUrl != null
        ? NetworkImage(logoUrl!)
        : null) as ImageProvider?,

    child: logoImage == null
        ? const Icon(
            Icons.add_a_photo,
            size: 40,
            color: Colors.deepOrange,
          )
        : null,

  ),
*/
/*
GestureDetector(
  onTap: pickLogo,
  child: CircleAvatar(


    radius: 50,
    backgroundColor: Colors.orange.shade100,

    backgroundImage: logoImage != null
        ? FileImage(logoImage!)
        : (logoBase64 != null
            ? MemoryImage(
                base64Decode(logoBase64!),
              )
            : null),

    child: logoImage == null &&
            logoBase64 == null
        ? const Icon(
            Icons.add_a_photo,
            size: 40,
            color: Colors.deepOrange,
          )
        : null,
  ),

  
    const SizedBox(height: 15),

OutlinedButton.icon(
  onPressed: removeLogo,
  icon: const Icon(Icons.delete, color: Colors.red),
  label: const Text(
    "Remove Logo",
    style: TextStyle(color: Colors.red),
  ),
),
  
),

*/
//),

GestureDetector(
  onTap: pickLogo,
  child: CircleAvatar(
    radius: 50,
    backgroundColor: Colors.orange.shade100,
    backgroundImage: logoImage != null
        ? FileImage(logoImage!)
        : (logoBase64 != null
            ? MemoryImage(base64Decode(logoBase64!))
            : null),
    child: logoImage == null && logoBase64 == null
        ? const Icon(
            Icons.add_a_photo,
            size: 40,
            color: Colors.deepOrange,
          )
        : null,
  ),
),

const SizedBox(height: 15),

/*OutlinedButton.icon(
  onPressed: removeLogo,
  icon: const Icon(
    Icons.delete,
    color: Colors.red,
  ),
  label: const Text(
    "Remove Logo",
    style: TextStyle(color: Colors.red),
  ),
),*/

if (logoImage != null || logoBase64 != null)
  OutlinedButton.icon(
    onPressed: removeLogo,
    icon: const Icon(
      Icons.delete,
      color: Colors.red,
    ),
    label: const Text(
      "Remove Logo",
      style: TextStyle(color: Colors.red),
    ),
  ),




            const SizedBox(height: 25),

            TextFormField(

              controller: mandalNameController,

              decoration: const InputDecoration(

                labelText: "Mandal Name",

                border: OutlineInputBorder(),

                prefixIcon: Icon(Icons.temple_hindu),

              ),

              /* validator: (value) {

                if (value == null ||
                    value.trim().isEmpty) {

                  return "Enter Mandal Name";

                }

                return null;

              }, */
              validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return "Enter Mandal Name";
  }

  if (!isValidMandalName(value.trim())) {
    return "Letters and spaces only";
  }

  return null;
},

            ),

            const SizedBox(height: 20),

            TextFormField(

              controller: addressController,

              maxLines: 3,

              decoration: const InputDecoration(

                labelText: "Address",

                border: OutlineInputBorder(),

                prefixIcon: Icon(Icons.location_on),

              ),

              validator: (value) {

                if (value == null ||
                    value.trim().isEmpty) {

                  return "Enter Address";

                }

                return null;

              },

            ),

            const SizedBox(height: 20),

            TextFormField(

              controller: emailController,

              readOnly: true,

              decoration: const InputDecoration(

                labelText: "Email",

                border: OutlineInputBorder(),

                prefixIcon: Icon(Icons.email),

              ),

            ),

            const SizedBox(height: 20),

TextFormField(
  controller: openingBalanceController,
  keyboardType: const TextInputType.numberWithOptions(decimal: true),
  decoration: const InputDecoration(
    labelText: "Opening Balance (Previous Year)",
    prefixText: "₹ ",
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.account_balance_wallet),
  ),
  validator: (value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter Opening Balance";
    }

    final amount = double.tryParse(value);

    if (amount == null) {
      return "Enter a valid amount";
    }

    if (amount < 0) {
      return "Balance cannot be negative";
    }

    return null;
  },
),



            const SizedBox(height: 20),

            ListTile(

              //tileColor: Colors.orange.shade50,

              leading: const Icon(
                Icons.calendar_today,
              ),

              title: const Text(
                "Registration Date",
              ),

              subtitle: Text(createdDate),

            ),

            const SizedBox(height: 30),
                        SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: isSaving
                    ? null
                    : updateMandalInformation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                ),
                icon: isSaving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child:
                            CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Icon(Icons.save),

                label: Text(
                  isSaving
                      ? "Saving..."
                      : "Save Changes",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 2,
              //color: const Color.fromARGB(255, 223, 255, 82),
              child: const Padding(
                padding: EdgeInsets.all(15),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.deepOrange,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Email cannot be changed here because it is linked with Firebase Authentication.",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    ),
  );
}
}