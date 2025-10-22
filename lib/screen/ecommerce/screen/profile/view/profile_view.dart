import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oneapp/const/app_pref.dart';
import 'package:oneapp/const/assets.dart';
import 'package:oneapp/screen/ecommerce/screen/auth%20copy/controller/auth_controller.dart';
import 'package:oneapp/screen/ecommerce/screen/auth%20copy/view/login_view.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/responsive.dart';
import '../../order_history/controller/order_history_controller.dart';
import '../../order_history/view/order_history_view.dart';
import '../../policies/view/policies_view.dart';
import '../../saved_address/view/saved_address_view.dart';
import '../../wish_list/view/wish_list_view.dart';
import '../controller/profile_controller.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final profileController = Get.put(EcomUserProfileController());

  @override
  void initState() {
    super.initState();
  }

  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: Text(
          'Profile',
          style: TextStyle(
            fontFamily: GoogleFonts.urbanist().fontFamily,
            color: AppColor.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: GetBuilder(
          init: authController,
          id: 'isUserLogged',
          builder: (auth) {
            return Column(
              children: [
                SizedBox(height: 20),
                // Menu Items
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildMenuItem(
                        icon: Icons.shopping_bag_outlined,
                        title: 'My Orders',
                        subtitle: 'Track your orders',
                        onTap: auth.isUserLogged == false
                            ? () => loginPopUp(context: context)
                            : () {
                                final orderController = Get.put(
                                  OrderHistoryController(),
                                );
                                orderController.clearAllVariables();
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const OrderHistoryView(),
                                  ),
                                );
                              },
                      ),
                      _buildDivider(),
                      _buildMenuItem(
                        icon: Icons.favorite_outline,
                        title: 'Wishlist',
                        subtitle: 'Your saved items',
                        onTap: auth.isUserLogged == false
                            ? () => loginPopUp(context: context)
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const EcomWishListView(),
                                  ),
                                );
                              },
                      ),
                      _buildDivider(),
                      _buildMenuItem(
                        icon: Icons.location_on_outlined,
                        title: 'Saved Address',
                        subtitle: 'Manage your addresses',
                        onTap: auth.isUserLogged == false
                            ? () => loginPopUp(context: context)
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const SavedAddressView(),
                                  ),
                                );
                              },
                      ),
                      _buildDivider(),
                      _buildMenuItem(
                        icon: Icons.policy_outlined,
                        title: 'Policies',
                        subtitle: 'Terms, Privacy & Support',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const PoliciesView(),
                            ),
                          );
                        },
                      ),
                      if (auth.isUserLogged == true) ...[
                        _buildDivider(),
                        _buildMenuItem(
                          icon: Icons.logout,
                          title: 'Logout',
                          subtitle: 'Sign out of your account',
                          iconColor: AppColor.redColor,
                          onTap: () {
                            AppPref.userToken = '';
                            logoutPopUp(context: context);
                          },
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: (iconColor ?? AppColor.primaryColor).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? AppColor.primaryColor,
                  size: 24,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColor.textGrey,
                        fontFamily: GoogleFonts.urbanist().fontFamily,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: AppColor.textGrey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      height: 1,
      color: AppColor.borderColor,
    );
  }

  ListTile profileActions({
    required Null Function() onTap,
    required String title,
    required String icon,
    Color? iconColor,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      onTap: onTap,
      leading: SvgPicture.string(icon, width: 24, height: 24),
      title: Text(
        title,
        style: TextStyle(
          fontFamily: GoogleFonts.urbanist().fontFamily,
          fontSize: Responsive.text * 2.2,
          color: iconColor ?? AppColor.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: iconColor == AppColor.appPrimary
          ? null
          : Icon(
              Icons.chevron_right,
              color: iconColor ?? AppColor.black,
              size: 20,
            ),
    );
  }
}

class EmptyProfilePictureWidget extends StatelessWidget {
  final bool? isLoading;
  const EmptyProfilePictureWidget({super.key, this.isLoading = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xffECECEC),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isLoading == true
              ? const CircularProgressIndicator(color: AppColor.appPrimary)
              : SvgPicture.string(
                  outlinedProfileSvg,
                  color: AppColor.appPrimary,
                ),
        ],
      ),
    );
  }
}
