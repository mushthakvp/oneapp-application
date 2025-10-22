import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../../../../../const/server_client.dart';
import '../../../const/environment.dart';
import '../../search/model/ecom_search_product_model.dart';
import '../model/ecom_home_data_model.dart';

class EcomHomeController extends GetxController {
  /* Get Home Data*/
  EcomHomeDataModel getEcomHomeDataModel = EcomHomeDataModel();
  
  // Use RxList for reactive updates and better performance
  final RxList<Section> category = <Section>[].obs;
  final RxList<EcomBanner> banners = <EcomBanner>[].obs;
  final RxList<EcomProduct> popularProducts = <EcomProduct>[].obs;
  final RxList<Section> topBrands = <Section>[].obs;
  final RxList<EcomProduct> topSellingProducts = <EcomProduct>[].obs;
  
  // Use RxBool for reactive state management
  final RxBool isLoading = false.obs;
  final RxBool isApiError = false.obs;
  final RxString errorMessage = ''.obs;

  // Location related variables
  final RxString location = ''.obs;
  final RxBool isLoadingLocation = false.obs;
  final RxDouble userLat = 0.0.obs;
  final RxDouble userLng = 0.0.obs;
  final RxBool locationPermissionDenied = false.obs;

  @override
  void onInit() {
    super.onInit();
    log("EcomHomeController: onInit called");
    // Check for location permission on initialization
    checkLocationPermission();
  }

  void addAllToList() {
    log("EcomHomeController: Adding placeholder data to lists");
    // Use batch updates for better performance
    category.addAll([
      Section(image: "https://picsum.photos/200"),
      Section(image: "https://picsum.photos/200"),
      Section(image: "https://picsum.photos/200"),
    ]);

    popularProducts.addAll([
      EcomProduct(images: ['https://picsum.photos/200']),
      EcomProduct(images: ['https://picsum.photos/200']),
      EcomProduct(images: ['https://picsum.photos/200']),
    ]);
    topBrands.addAll([Section(), Section(), Section()]);
    topSellingProducts.addAll([
      EcomProduct(images: ['https://picsum.photos/200']),
      EcomProduct(images: ['https://picsum.photos/200']),
      EcomProduct(images: ['https://picsum.photos/200']),
    ]);
  }

  void clearAllList() {
    log("EcomHomeController: Clearing all lists");
    // Use batch clear for better performance
    category.clear();
    banners.clear();
    popularProducts.clear();
    topBrands.clear();
    topSellingProducts.clear();
  }

  bool _isRequestingPermission = false;

  Future<void> checkLocationPermission() async {
    // Check if a request is already in progress
    if (_isRequestingPermission) {
      log(
        "EcomHomeController: A location permission request is already in progress, skipping",
      );
      return;
    }

    try {
      _isRequestingPermission = true;
      log("EcomHomeController: Starting location permission check");
      isLoadingLocation.value = true;

      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      log("EcomHomeController: Location services enabled: $serviceEnabled");

      if (!serviceEnabled) {
        // Location services are not enabled
        log("EcomHomeController: Location services disabled");
        errorMessage.value =
            'Location services are disabled. Please enable location services in settings.';
        locationPermissionDenied.value = true;
        isLoadingLocation.value = false;
        return;
      }

      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      log("EcomHomeController: Current permission status: $permission");

      if (permission == LocationPermission.denied) {
        // Request permission
        log("EcomHomeController: Permission denied, requesting permission...");
        permission = await Geolocator.requestPermission();
        log(
          "EcomHomeController: After request, permission status: $permission",
        );

        if (permission == LocationPermission.denied) {
          // Permission denied
          errorMessage.value =
              'Location permission is denied. We need your location to show nearby products.';
          locationPermissionDenied.value = true;
          isLoadingLocation.value = false;
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Permission denied forever
        errorMessage.value =
            'Location permission is permanently denied. Please enable location in app settings.';
        locationPermissionDenied.value = true;
        isLoadingLocation.value = false;
        return;
      }

      // Permission granted, get location
      locationPermissionDenied.value = false;
      getCurrentLocation();
    } finally {
      // Always reset the flag when done
      _isRequestingPermission = false;
    }
  }

  // Open app settings
  Future<void> openAppSettings() async {
    await Geolocator.openAppSettings();
  }

  // Open location settings
  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  // Get current location
  Future<void> getCurrentLocation() async {
    isLoadingLocation.value = true;
    locationPermissionDenied.value = false;
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 15),
      );

      userLat.value = position.latitude;
      userLng.value = position.longitude;

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        final tempLocation =
            '${placemark.locality ?? ''}, ${placemark.subAdministrativeArea ?? ''}, ${placemark.administrativeArea ?? ''}, ${placemark.country ?? ''}';
        location.value = tempLocation
            .replaceAll(RegExp(r', ,'), ',')
            .replaceAll(RegExp(r',$'), '');
        log("EcomHomeController: Location string: ${location.value}");
      } else {
        location.value = 'Location found';
        log(
          "EcomHomeController: No placemarks found, using default location string",
        );
      }

      // Once location is retrieved, fetch home data
      if (userLat.value != 0.0 && userLng.value != 0.0) {
        log("EcomHomeController: Calling getHomeViewData with context");
        if (Get.context != null && Get.context!.mounted) {
          getHomeViewData(context: Get.context!);
        }
      } else {
        log(
          "EcomHomeController: userLat or userLng is null, can't fetch home data",
        );
      }
    } on PlatformException catch (e) {
      log("EcomHomeController: Platform error getting location: ${e.message}");
      errorMessage.value = 'Platform error: ${e.message}';
      isApiError.value = true;
    } on TimeoutException catch (_) {
      log("EcomHomeController: Location request timed out");
      errorMessage.value = 'Location request timed out. Please try again.';
      isApiError.value = true;
    } catch (e) {
      log("EcomHomeController: Error getting location: ${e.toString()}");
      errorMessage.value = 'Error getting location: ${e.toString()}';
      isApiError.value = true;
    } finally {
      isLoadingLocation.value = false;
    }
  }

  // Retry getting location and home data
  void retryLocationAndData(BuildContext context) {
    log("EcomHomeController: Retrying location and data fetch");
    errorMessage.value = '';
    isApiError.value = false;
    checkLocationPermission();
  }

  Future<void> getHomeViewData({required BuildContext context}) async {
    if (userLat.value == 0.0 || userLng.value == 0.0) {
      log(
        "EcomHomeController: Location information missing, cannot fetch home data",
      );
      errorMessage.value =
          'Location information is required to show products in your area.';
      isApiError.value = true;
      return;
    }

    log(
      "EcomHomeController: Starting home data fetch with lat: ${userLat.value}, lng: ${userLng.value}",
    );
    isLoading.value = true;

    try {
      final url =
          "${EcomEnvironment.homeData}?userLat=${userLat.value}&userLng=${userLng.value}";
      log("EcomHomeController: API URL: $url");

      List response = await ServerClient.get(url, context: context);

      log("EcomHomeController: API response status: ${response.first}");

      if (response.first >= 200 && response.first < 300) {
        log("EcomHomeController: API call successful");
        getEcomHomeDataModel = EcomHomeDataModel.fromJson(response.last);

        log("EcomHomeController: Model parsed successfully");
        log(
          "EcomHomeController: Banners count: ${getEcomHomeDataModel.banners?.length ?? 0}",
        );
        log(
          "EcomHomeController: Categories count: ${getEcomHomeDataModel.sections?.length ?? 0}",
        );
        log(
          "EcomHomeController: Products count: ${getEcomHomeDataModel.products?.length ?? 0}",
        );
        log(
          "EcomHomeController: Top brands count: ${getEcomHomeDataModel.topBrands?.length ?? 0}",
        );
        log(
          "EcomHomeController: Top selling products count: ${getEcomHomeDataModel.topSellingProducts?.length ?? 0}",
        );

        clearAllList();

        if (getEcomHomeDataModel.banners != null) {
          banners.addAll(getEcomHomeDataModel.banners!);
          log("EcomHomeController: Added ${banners.length} banners to list");
        }

        if (getEcomHomeDataModel.sections != null) {
          category.addAll(getEcomHomeDataModel.sections!);
          log(
            "EcomHomeController: Added ${category.length} categories to list",
          );
        }

        if (getEcomHomeDataModel.products != null) {
          popularProducts.addAll(getEcomHomeDataModel.products!);
          log(
            "EcomHomeController: Added ${popularProducts.length} popular products to list",
          );
        }

        if (getEcomHomeDataModel.topBrands != null) {
          topBrands.addAll(getEcomHomeDataModel.topBrands!);
          log(
            "EcomHomeController: Added ${topBrands.length} top brands to list",
          );
        }

        if (getEcomHomeDataModel.topSellingProducts != null) {
          topSellingProducts.addAll(getEcomHomeDataModel.topSellingProducts!);
          log(
            "EcomHomeController: Added ${topSellingProducts.length} top selling products to list",
          );
        }

        isApiError.value = false;
        log("EcomHomeController: Data processing completed successfully");
      } else {
        isApiError.value = true;
        errorMessage.value = response.last ?? 'Failed to load home data';
        log("EcomHomeController: API error - ${errorMessage.value}");
      }
    } catch (e) {
      log("EcomHomeController: Exception in getHomeViewData: ${e.toString()}");
      clearAllList();
      isApiError.value = true;
      errorMessage.value = 'Error loading data: ${e.toString()}';
    } finally {
      isLoading.value = false;
      log("EcomHomeController: Updating UI with isLoading = false");
    }
  }

  void clearVariables() {
    log("EcomHomeController: Clearing all variables");
    getEcomHomeDataModel = EcomHomeDataModel();
    category.clear();
    banners.clear();
    popularProducts.clear();
    topBrands.clear();
    topSellingProducts.clear();
    isApiError.value = false;
    errorMessage.value = '';
    location.value = '';
    userLat.value = 0.0;
    userLng.value = 0.0;
    locationPermissionDenied.value = false;
  }
}
