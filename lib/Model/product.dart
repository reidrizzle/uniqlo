class Product {
  String imageUrl;
  String imgLabel;
  String price;

  Product(this.imageUrl, this.imgLabel, this.price);

  static List<Product> samples = [
    Product(
      'assets/images/airism_cotton_tshirt.png',
      'AIRism Cotton Oversized Crew Neck T-Shirt',
      'THB 590',
    ),
    Product(
      'assets/images/ultra_light_down.png',
      'Ultra Light Down Jacket',
      'THB 1,990',
    ),
    Product(
      'assets/images/heattech_crew_neck.png',
      'HEATTECH Extra Warm Crew Neck Long Sleeve',
      'THB 790',
    ),
    Product(
      'assets/images/wide_straight_jeans.png',
      'Wide Straight Jeans',
      'THB 1,490',
    ),
    Product(
      'assets/images/linen_blend_shirt.png',
      'Linen Blend Relaxed Long Sleeve Shirt',
      'THB 990',
    ),
  ];
}
