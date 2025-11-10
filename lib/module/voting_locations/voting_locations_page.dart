import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:somali_web/module/voting_locations/voting_locations_controller.dart';
import 'package:somali_web/widgets/section_body.dart';

class VotingLocationsPage extends StatefulWidget {
  const VotingLocationsPage({super.key});

  @override
  State<VotingLocationsPage> createState() => _VotingLocationsPageState();
}

class _VotingLocationsPageState extends State<VotingLocationsPage> {
  final VotingLocationsController controller = Get.put(VotingLocationsController());

  @override
  void initState() {
    super.initState();
    controller.fetchVotingLocations();
  }

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Voting Locations",
      hintTitle: "",
      onChange: (p0) {},
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () => controller.showAddDialog(context),
                icon: const Icon(Icons.add),
                label: const Text("Add Voting Location"),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.votingLocations.length,
                  itemBuilder: (context, index) {
                    final location = controller.votingLocations[index];
                    return Card(
                      child: ListTile(
                        title: Text(location["name"]),
                        subtitle: Text(
                          "Created At: ${location["createdAt"].toString().split(" ").first}",
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: AppColors.midGreyColor),
                              onPressed: () => controller.showAddDialog(context, index: index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: AppColors.midGreyColor),
                              onPressed: () => controller.deleteVotingLocation(index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
