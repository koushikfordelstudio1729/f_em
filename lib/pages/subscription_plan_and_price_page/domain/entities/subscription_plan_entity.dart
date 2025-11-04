class SubscriptionPlanAndPriceEntity {


  final String? price;
  final String? priceINR;
  final String? name;
  final String? vasPrice;
  final String? planDiscount;
  final List<String>? planDetails;

  SubscriptionPlanAndPriceEntity({required this.price, required this.priceINR, required this.name, required this.vasPrice, required this.planDiscount, required this.planDetails});

   
   SubscriptionPlanAndPriceEntity copyWith({
    String? price,
    String? name,
    String? vasPrice,
    String? planDiscount,
    List<String>? planDetails,
  }) {
    return SubscriptionPlanAndPriceEntity(
      price: price ?? this.price,
      priceINR: priceINR ?? this.priceINR,
      name: name ?? this.name,
      vasPrice: vasPrice ?? this.vasPrice,
      planDiscount: planDiscount ?? this.planDiscount,
      planDetails: planDetails ?? this.planDetails,
    );
  }

}