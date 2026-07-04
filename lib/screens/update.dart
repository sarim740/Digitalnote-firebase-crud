import 'package:digitalnotes/database/firebasecrud.dart';
import 'package:flutter/material.dart';

class UpdateScreen extends StatefulWidget {
  final String title;
  final String detail;
  final String id;

  const UpdateScreen({
    super.key,
    required this.title,
    required this.detail,
    required this.id,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController detailcontroller = TextEditingController();

  @override
  void initState() {
    titlecontroller.text = widget.title;
    detailcontroller.text = widget.detail;
    super.initState();
  }

  @override
  void dispose() {
    titlecontroller.dispose();
    detailcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titlecontroller,
                  decoration: InputDecoration(
                    labelText: "Title",

                    prefixIcon: const Icon(Icons.title),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: detailcontroller,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: "Details",
                    hintText: "Write your note here...",
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Firebasecrud().update(
                        titlecontroller.text,
                        detailcontroller.text,
                        widget.id,
                      );

                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Note updated successfully"),
                        ),
                      );
                    },
                    icon: const Icon(Icons.save),
                    label: const Text("Update Note"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
