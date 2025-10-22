class Urls {
  static const String baseUrl = "https://api.kmams.in/user/";

  /* --------AUTH-------- */
  static const String sendOtp = "${baseUrl}send-otp";
  static const String verifyOtp = "${baseUrl}verify-otp";

  /* -------- Wallet -------- */
  static const String getWallet = "${baseUrl}get-wallet-history";

  /* --------AUTH-------- */
  static const String login = "${baseUrl}login";
  static const String register = "${baseUrl}register";
  static const String resendOtp = "${baseUrl}resend-otp";
  static const String setNewPassword = "${baseUrl}set-password";
  static const String getRoles = "${baseUrl}get-roles";
  static const String getCompany = "${baseUrl}get-companies";

  /* --------HOME-------- */
  static const String getHomeData = "${baseUrl}get-home-page?";

  /* --------Doctor-------- */
  static const String getDoctorList = "${baseUrl}get-doctors";
  static const String getDoctorCategories = "${baseUrl}get-categories";
  static const String getDoctorBanners = "${baseUrl}get-banners";
  static const String getDoctorDetails = "${baseUrl}get-doctor-details?id=";
  static const String getDoctoReviews = "${baseUrl}get-reviews";
  static const String getDoctorAppointment =
      "${baseUrl}get-doctor-appointments";
  static const String getDoctorslot = "${baseUrl}get-slots";
  static const String doctorBookSlot = "${baseUrl}book-slot";
  static const String rescheduleDoctorAppoinment =
      '${baseUrl}reschedule-appointment';

  /* EARN */
  static const String getEarnData = "${baseUrl}get-earnings";

  /* COUPON */
  static const String getCouponData = "${baseUrl}get-coupon";
  static const String addCoupon = "${baseUrl}add-coupon";
  static const String updateCoupon = "${baseUrl}update-coupon";
  static const String deleteCoupon = "${baseUrl}delete-coupon?couponId=";

  /* SESSION */
  static const String getSessionData = "${baseUrl}get-sessions?";
  static const String addLiveSession = "${baseUrl}add-live-session";
  static const String joinSession = "${baseUrl}join-session?sessionId=";
  static const String endSession = "${baseUrl}end-session?sessionId=";

  /* REVIEW */
  static const String getReviewData = "${baseUrl}get-review?";

  static const String updateProfileData = "${baseUrl}update-profile";
  static const String getProfileData = "${baseUrl}get-profile";
  static const String submitMedicineReview = '${baseUrl}add-review';
}
