import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';

class VotingLocationsController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// Reactive list of voting locations
  RxList<Map<String, dynamic>> votingLocations = <Map<String, dynamic>>[].obs;

  /// Text controller for dialog input
  final TextEditingController locationController = TextEditingController();

  /// Fetch all voting locations
  Future<void> fetchVotingLocations() async {
    try {
      log("Fetching voting locations from Firestore...");
      final snapshot = await firestore
          .collection("voting_locations")
          .orderBy("createdAt", descending: true)
          .get();

      if (snapshot.docs.isEmpty) {
        log("⚠️ No voting locations found.");
        votingLocations.clear();
        return;
      }

      votingLocations.assignAll(
        snapshot.docs.map((doc) {
          return {
            "id": doc.id,
            "name": doc["name"],
            "createdAt": (doc["createdAt"] as Timestamp).toDate(),
          };
        }).toList(),
      );

      log("✅ Voting locations fetched successfully: ${votingLocations.length}");
    } catch (e, st) {
      log("❌ Error fetching voting locations: $e\n$st");
      Get.snackbar("Error", "Failed to fetch voting locations.");
    }
  }

  /// Add a new voting location
  Future<void> addVotingLocation(String name) async {
    try {
      if (name.trim().isEmpty) {
        Get.snackbar("Error", "Location name cannot be empty.");
        return;
      }

      // Check for duplicates
      if (votingLocations.any(
        (loc) =>
            loc["name"].toString().toLowerCase() == name.trim().toLowerCase(),
      )) {
        Get.snackbar("Error", "Voting location already exists.");
        return;
      }

      final docRef = await firestore.collection("voting_locations").add({
        "name": name.trim(),
        "createdAt": DateTime.now(),
      });

      votingLocations.insert(0, {
        "id": docRef.id,
        "name": name.trim(),
        "createdAt": DateTime.now(),
      });

      Get.snackbar("Success", "Voting location added.");
      log("✅ Added voting location with ID: ${docRef.id}");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to add voting location.");
      log("❌ Error adding location: $e\n$st");
    }
  }

  /// Update an existing voting location
  Future<void> updateVotingLocation(int index, String name) async {
    try {
      final loc = votingLocations[index];
      final id = loc["id"];

      if (name.trim().isEmpty) {
        Get.snackbar("Error", "Location name cannot be empty.");
        return;
      }

      if (votingLocations.any(
        (loc) =>
            loc["name"].toString().toLowerCase() == name.trim().toLowerCase() &&
            votingLocations.indexOf(loc) != index,
      )) {
        Get.snackbar("Error", "Voting location already exists.");
        return;
      }

      await firestore.collection("voting_locations").doc(id).update({
        "name": name.trim(),
      });

      votingLocations[index] = {...loc, "name": name.trim()};
      Get.snackbar("Success", "Voting location updated.");
      log("✅ Updated voting location: $id");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to update voting location.");
      log("❌ Error updating location: $e\n$st");
    }
  }

  /// Delete a voting location
  Future<void> deleteVotingLocation(int index) async {
    try {
      final loc = votingLocations[index];
      final id = loc["id"];

      await firestore.collection("voting_locations").doc(id).delete();
      votingLocations.removeAt(index);

      Get.snackbar("Deleted", "Voting location removed.");
      log("🗑️ Deleted voting location: $id");
    } catch (e, st) {
      Get.snackbar("Error", "Failed to delete voting location.");
      log("❌ Error deleting location: $e\n$st");
    }
  }

  /// Show dialog for adding or editing location
  void showAddDialog(BuildContext context, {int? index}) {
    final isEditing = index != null;

    if (isEditing) {
      locationController.text = votingLocations[index]["name"];
    } else {
      locationController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: const Color(0xFFF8EDF8),
        title: Text(
          isEditing ? "Edit Voting Location" : "Add Voting Location",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: locationController,
          decoration: const InputDecoration(
            hintText: "Enter location name",
            border: UnderlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: AppColors.midGreyColor),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final name = locationController.text.trim();
              if (name.isEmpty) {
                Get.snackbar("Error", "Location name cannot be empty.");
                return;
              }

              if (isEditing) {
                updateVotingLocation(index!, name);
              } else {
                addVotingLocation(name);
              }
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.kPrimaryColor,
            ),
            child: Text("Save", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    locationController.dispose();
    super.onClose();
  }
}
