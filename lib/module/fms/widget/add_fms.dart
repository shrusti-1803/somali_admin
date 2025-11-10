import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/widgets/custom_text_field.dart';

import '../../../widgets/custom_button.dart';
import '../controller/fms_controller.dart';

class AddFms extends StatelessWidget {
  const AddFms({super.key, required this.controller, this.id});
  final FmsController controller;
  final String? id;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Expanded(
              child: Text(
                "Add Federal Member State",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Icon(Icons.close, size: 16),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Text("FMS Name"),
        SizedBox(height: 6),
        CustomTextField(
          controller: controller.nameController,
          hintText: "FMS Name",
          fillColor: Colors.grey.withValues(alpha: 0.4),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomButton(
              onTap: () {
                if (id != null) {
                  controller.editFms(id!);
                } else {
                  controller.addFms();
                }
              },
              title: id != null ? "Update FMS" : "Add FMS",
              horizontalPadding: 40,
            ),
          ],
        ),
      ],
    );
  }
}
