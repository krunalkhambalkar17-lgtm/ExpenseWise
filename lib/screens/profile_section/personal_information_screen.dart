import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState
    extends State<PersonalInformationScreen> {

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final incomeController =
  TextEditingController();

  final dobController =
  TextEditingController();

  final addressController =
  TextEditingController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfileData();
  }

  Future<void> loadProfileData() async {

    final prefs =
    await SharedPreferences.getInstance();

    setState(() {

      nameController.text =
          prefs.getString("name") ?? "";

      emailController.text =
          prefs.getString("email") ?? "";

      phoneController.text =
          prefs.getString("phone") ?? "";

      incomeController.text =
          prefs.getString("income") ?? "";

      dobController.text =
          prefs.getString("dob") ?? "";

      addressController.text =
          prefs.getString("address") ?? "";

      isLoading = false;
    });
  }

  Future<void> saveProfile() async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "name",
      nameController.text,
    );

    await prefs.setString(
      "email",
      emailController.text,
    );

    await prefs.setString(
      "phone",
      phoneController.text,
    );

    await prefs.setString(
      "income",
      incomeController.text,
    );

    await prefs.setString(
      "dob",
      dobController.text,
    );

    await prefs.setString(
      "address",
      addressController.text,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Profile Updated Successfully",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {
      return const Scaffold(
        body: Center(
          child:
          CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8FAFC),

      appBar: AppBar(
        backgroundColor:
        Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Personal Information",
          style: TextStyle(
            color: Colors.black,
            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),
        child: Column(
          children: [

            /// Profile Image
            Stack(
              children: [

                CircleAvatar(
                  radius: 45,
                  backgroundColor:
                  Colors.blue.shade100,
                  backgroundImage:
                  const AssetImage(
                    "assets/logo/user.png",
                  ),
                ),

                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration:
                    const BoxDecoration(
                      color:
                      Color(0xFF2563EB),
                      shape:
                      BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color:
                      Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 30,
            ),

            _buildField(
              "Full Name",
              nameController,
            ),

            const SizedBox(
              height: 15,
            ),

            _buildField(
              "Email",
              emailController,
            ),

            const SizedBox(
              height: 15,
            ),

            _buildField(
              "Phone Number",
              phoneController,
            ),

            const SizedBox(
              height: 15,
            ),

            _buildField(
              "Monthly Income",
              incomeController,
            ),

            const SizedBox(
              height: 15,
            ),

            _buildField(
              "Date of Birth",
              dobController,
              suffixIcon:
              Icons.calendar_today_outlined,
            ),

            const SizedBox(
              height: 15,
            ),

            _buildField(
              "Address",
              addressController,
            ),

            const SizedBox(
              height: 30,
            ),

            SizedBox(
              width:
              double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () async {
                  await saveProfile();
                },
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                    0xFF2563EB,
                  ),
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                      14,
                    ),
                  ),
                ),
                child: const Text(
                  "Save Changes",
                  style: TextStyle(
                    color:
                    Colors.white,
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
      String label,
      TextEditingController controller, {
        IconData? suffixIcon,
      }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [

        Text(
          label,
          style: const TextStyle(
            fontWeight:
            FontWeight.w600,
            fontSize: 13,
          ),
        ),

        const SizedBox(
          height: 8,
        ),

        TextField(
          controller: controller,
          decoration:
          InputDecoration(
            suffixIcon:
            suffixIcon != null
                ? Icon(
              suffixIcon,
              size: 20,
            )
                : null,
            filled: true,
            fillColor:
            Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
            border:
            OutlineInputBorder(
              borderRadius:
              BorderRadius
                  .circular(
                12,
              ),
              borderSide:
              BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}