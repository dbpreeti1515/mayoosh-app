import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SupportScreen extends StatefulWidget {
  @override
  _SupportScreenState createState() => _SupportScreenState();
}
class _SupportScreenState extends State<SupportScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  // FocusNodes to track focus state
  final FocusNode _firstNameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _messageFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    // Add listeners to update UI on focus changes
    _firstNameFocusNode.addListener(() => setState(() {}));
    _emailFocusNode.addListener(() => setState(() {}));
    _messageFocusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    // Dispose controllers and focus nodes
    _firstNameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _firstNameFocusNode.dispose();
    _emailFocusNode.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }
  void _sendMessage() {
    final firstName = _firstNameController.text.trim();
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    if (firstName.isEmpty || email.isEmpty || message.isEmpty) {
      // Show a snackbar if any field is empty
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    if (!RegExp(r"^[a-zA-Z]+$").hasMatch(firstName)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a valid first name.')),
      );
      return;
    }

    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a valid email address.')),
      );
      return;
    }

    // Submit the data
    print('First Name: $firstName');
    print('Email: $email');
    print('Message: $message');

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Message sent successfully!')),
    );

    // Clear the fields
    _firstNameController.clear();
    _emailController.clear();
    _messageController.clear();
  }

  Widget _buildInputField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required String iconPath,
    required FocusNode focusNode,
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.grey),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Row(
              crossAxisAlignment: maxLines > 1
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  iconPath,
                  color: focusNode.hasFocus ? Colors.orange : Colors.black,
                  width: 24,
                  height: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: inputType,
                    maxLines: maxLines,
                    decoration: InputDecoration(
                      hintText: hintText,

                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputFieldMessage({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required String iconPath,
    required FocusNode focusNode,
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.grey),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Row(
              crossAxisAlignment: maxLines > 1
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: SvgPicture.asset(
                    iconPath,
                    color: focusNode.hasFocus ? Colors.orange : Colors.black,
                    width: 24,
                    height: 24,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: inputType,
                    maxLines: maxLines,
                    decoration: InputDecoration(
                      hintText: hintText,
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Center(
                child: Text(
                  "Support",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Image.asset(
                  'assets/images/support_img.png',
                  width: 300,
                  height: 300,
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "We'd Love to Hear from You",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'Let us know how we can assist you',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),
              _buildInputField(
                label: 'Name :',
                hintText: 'Kiara Sharma',
                controller: _firstNameController,
                focusNode: _firstNameFocusNode,
                iconPath: 'assets/images/support_name.svg',
              ),
              const SizedBox(height: 20),
              _buildInputField(
                label: 'Email Address :',
                hintText: 'kiarasharma02@gmail.com',
                controller: _emailController,
                focusNode: _emailFocusNode,
                iconPath: 'assets/images/support_email.svg',
                inputType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              _buildInputFieldMessage(
                label: 'Message :',
                hintText: "I'd like to inquire about...",
                controller: _messageController,
                focusNode: _messageFocusNode,
                iconPath: 'assets/images/suppport_msg.svg',
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: GestureDetector(
                  onTap: () async {
                    // _sendMessage();

                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (BuildContext context) {
                        return Container(
                          width: double.infinity, // Full width
                          padding: const EdgeInsets.only(top: 20,left: 20,right: 20,bottom:50),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      alignment: Alignment.topRight,
                                      child: SvgPicture.asset(
                                        'assets/images/circle_blank.svg',
                                        width: MediaQuery.of(context).size.width * 0.06,
                                        height: MediaQuery.of(context).size.width * 0.06,
                                      ),
                                    ),
                                    Positioned(
                                      right: MediaQuery.of(context).size.width * 0.020,
                                      top: MediaQuery.of(context).size.width * 0.02,
                                      child: SvgPicture.asset(
                                        'assets/images/circle_cancel.svg',
                                        width: MediaQuery.of(context).size.width * 0.02,
                                        height: MediaQuery.of(context).size.width * 0.02,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                "Thank you for reaching out !",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.only(left: 30),
                                child: Row(
                                  children: [
                                    Text(
                                      "Our team will get back to you  shortly .",
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(width: 20,),
                                    Container(
                                      alignment: Alignment.bottomRight,
                                      child: SvgPicture.asset(
                                        "assets/images/emoji_delete.svg",
                                        width: 24.0,
                                        height: 24.0,
                                      ),
                                    ),

                                  ],
                                ),
                              ),

                            ],
                          ),
                        );
                      },
                    );
                    await Future.delayed(Duration(seconds: 1));
                    Navigator.pop(context);
                    _firstNameController.clear();
                    _emailController.clear();
                    _messageController.clear();
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF7043), Color(0xFFFFA726)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Text(
                        "Send Message",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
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
