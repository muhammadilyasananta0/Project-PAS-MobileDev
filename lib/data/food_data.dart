class Food {
  final String name;
  final int price;
  final String description;
  final String image;

  Food({
    required this.name,
    required this.price,
    required this.description,
    required this.image,
  });
}

List<Food> foodList = [
  Food(
    name: 'Nasi Goreng Spesial',
    price: 25000,
    description: 'Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.',
    image: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500',
  ),
  Food(
    name: 'Ayam Bakar Madu',
    price: 30000,
    description: 'Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.',
    image: 'https://images.unsplash.com/photo-1532550907401-a500c9a57435?w=500',
  ),
  Food(
    name: 'Sate Ayam Madura',
    price: 28000,
    description:
        '10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.',
    image: 'https://images.unsplash.com/photo-1529042410759-befb1204b468?w=500',
  ),
  Food(
    name: 'Mie Ayam Bakso',
    price: 20000,
    description: 'Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.',
    image: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=500',
  ),
  Food(
    name: 'Es Teh Manis Jumbo',
    price: 8000,
    description:
        'Minuman teh melati segar dengan gula asli dan es batu kristal.',
    image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=500',
  ),
];
