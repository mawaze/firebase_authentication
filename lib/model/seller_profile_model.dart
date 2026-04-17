class SellerProfileModel {
  final String brandName;
  final String currentPlan;
  final String brandWebsiteLink;
  final String username;
  final String fullName;
  final String email;
  final String address;
  final String phoneNumber;
  final String whatsappNumber;
  final String cnic;

  const SellerProfileModel({
    required this.brandName,
    required this.currentPlan,
    required this.brandWebsiteLink,
    required this.username,
    required this.fullName,
    required this.email,
    required this.address,
    required this.phoneNumber,
    required this.whatsappNumber,
    required this.cnic,
  });

  SellerProfileModel copyWith({
    String? brandName,
    String? currentPlan,
    String? brandWebsiteLink,
    String? username,
    String? fullName,
    String? email,
    String? address,
    String? phoneNumber,
    String? whatsappNumber,
    String? cnic,
  }) {
    return SellerProfileModel(
      brandName:        brandName        ?? this.brandName,
      currentPlan:      currentPlan      ?? this.currentPlan,
      brandWebsiteLink: brandWebsiteLink ?? this.brandWebsiteLink,
      username:         username         ?? this.username,
      fullName:         fullName         ?? this.fullName,
      email:            email            ?? this.email,
      address:          address          ?? this.address,
      phoneNumber:      phoneNumber      ?? this.phoneNumber,
      whatsappNumber:   whatsappNumber   ?? this.whatsappNumber,
      cnic:             cnic             ?? this.cnic,
    );
  }
}