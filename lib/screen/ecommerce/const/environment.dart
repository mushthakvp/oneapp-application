class EcomEnvironment {
  static const String baseUrl = "https://api.kmams.in/";

  /* Home */
  static String homeData = "${baseUrl}user/get-home-data";

  /* SEARCH */
  static String getSearchHomeData =
      "${baseUrl}user/get-search-pageData?limit=10&page=1";
  static String getProductData = "${baseUrl}user/get-product";
  static String filterProductData = "${baseUrl}user/get-filtered-product-count";

  static String removeSearchedHistoryData = "${baseUrl}user/getHome";

  /* Product Detail View */
  static String productDetailData = "${baseUrl}user/get-product-detail?";

  /* Category */
  static String getSections = "${baseUrl}user/get-section";
  static String getCategoryBySection = "${baseUrl}user/get-categories";
  static String getSubCategoryByCategory =
      "${baseUrl}user/getSubCategories?categoryId=";

  /* Cart */
  static String productAddToCart = "${baseUrl}user/add-to-cart";
  static String getEcomCart = "${baseUrl}user/get-cart";
  static String ecomCartAction = "${baseUrl}user/cart-action?action=";
  static String getEcomShippingAddress =
      "${baseUrl}user/get-shipping-address?limit=10&page=1";

  /* WishList */
  static String ecomWishListAction = "${baseUrl}user/wish-list-action";
  static String getEcomWishList = "${baseUrl}user/get-wish-list";
  static String moveToWishListFromCart =
      "${baseUrl}user/move-to-wishList-from-cart";

  /* Saved Address */
  static String ecomGetAddress = "${baseUrl}user/get-shipping-address";
  static String addEcomAddress = "${baseUrl}user/add-shipping-address";
  static String updateEcomAddress = "${baseUrl}user/update-shipping-address";
  static String deleteEcomAddress = "${baseUrl}user/delete-shipping-address";

  /* CHeckout */
  static String verifyPayment = "${baseUrl}user/razorPay/success";
  static String initiateCheckout =
      "${baseUrl}user/proceed-to-checkout?paymentType=";

  /* Filter */
  static String getFilterPageData = "${baseUrl}user/get-filter-page-data?";

  /* Order */
  static String getOrderHistoryData = "${baseUrl}user/get-order-history";
  static String getOrderDetails = "${baseUrl}user/get-single-order-history/";
  static String getTrckingStatus =
      "${baseUrl}user/get-shipping-status?orderId=";
  /* Coupon */
  static String getCoupon = "${baseUrl}user/get-coupons";
  static String applyCoupon = "${baseUrl}user/apply-coupon";
  static String removeCoupon = "${baseUrl}user/remove-coupon";

  /* Reviews */
  static String getProductReviews = "${baseUrl}user/get-product-review?id=";
  static String addReview = "${baseUrl}user/add-review";

  /* Profile */
  static String getProfileHomeData = "${baseUrl}user/get-profile";

  /* SERVICE URLS */
  static String serviceCategoryUrl = '${baseUrl}service-worker/category';
  static String serviceProfileUrl = '${baseUrl}service/profile';
  static String serviceRequestProfileUrl = '${baseUrl}service/my-profile';
}
