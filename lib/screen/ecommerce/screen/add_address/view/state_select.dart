import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';

import '../../../../../const/colors.dart';
import '../controller/add_address_controller.dart';

class StateSelectionScreen extends StatefulWidget {
  final List<Map<String, dynamic>> stateAndDistrict;

  const StateSelectionScreen({
    super.key,
    required this.stateAndDistrict,
  });

  @override
  State<StateSelectionScreen> createState() => _StateSelectionScreenState();
}

class _StateSelectionScreenState extends State<StateSelectionScreen> {
  TextEditingController searchController = TextEditingController();
  List<Map<String, dynamic>> filteredStates = [];

  @override
  void initState() {
    super.initState();
    filteredStates = widget.stateAndDistrict;
  }

  void _searchStates(String query) {
    setState(() {
      filteredStates = widget.stateAndDistrict.where((state) {
        return state['state'].toString().toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  final controller = Get.put(AddAddressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColor.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColor.black,
                width: .2,
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              size: 18,
              color: Colors.black,
            ),
          ),
        ),
        title: const Text(
          "Add Address",
          style: TextStyle(
            color: AppColor.black,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextFormField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search State',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.3),
                    width: .3,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: AppColor.black.withOpacity(.3),
                    width: .3,
                  ),
                ),
              ),
              onChanged: _searchStates,
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: filteredStates.length,
              itemBuilder: (context, index) {
                final state = filteredStates[index];
                return ListTile(
                  title: Text(state['state']),
                  onTap: () {
                    controller.setSelectedState(state: state['state'], list: state['district']);

                    Navigator.pop(context, state);
                  },
                );
              },
              separatorBuilder: (context, index) => const Divider(height: 5),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
