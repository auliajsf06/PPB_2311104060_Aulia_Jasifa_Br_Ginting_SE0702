import '../models/product.dart';

class ProductData {
  // Hard-coded product list (uses local assets in /assets/)
  static List<Product> products = [
    Product(
      id: 1,
      name: 'Smartphone Galaxy 24 Ultra',
      description:
          'Smartphone premium dengan kamera resolusi tinggi, performa cepat, dan layar AMOLED tajam untuk produktivitas serta hiburan.',
      price: 12999000,
      image: 'assets/Samsung Galaxy S24 Ultra.jpeg',
      category: 'Electronics',
      rating: 4.8,
      stock: 15,
    ),
    Product(
      id: 2,
      name: 'MacBook Pro',
      description:
          'Laptop profesional dengan performa tinggi, cocok untuk desain, editing video, dan pekerjaan kreatif.',
      price: 18500000,
      image: 'assets/MacBook Pro.jpeg',
      category: 'Electronics',
      rating: 4.9,
      stock: 8,
    ),
    Product(
      id: 3,
      name: 'Headphones',
      description:
          'Perangkat audio dengan kualitas suara jernih dan bass kuat, ideal untuk mendengarkan musik atau bermain game.',
      price: 1499000,
      image: 'assets/Sony Headphones.jpeg',
      category: 'Audio',
      rating: 4.7,
      stock: 45,
    ),
    Product(
      id: 4,
      name: 'Wireless Earbuds',
      description: 'Wireless earbuds nyaman dengan kualitas suara tinggi.',
      price: 4299000,
      image: 'assets/Wireless Earbuds.jpeg',
      category: 'Wearables',
      rating: 4.6,
      stock: 22,
    ),
    Product(
      id: 5,
      name: 'Mechanical Keyboard',
      description:
          'Keyboard dengan switch mekanik untuk respons cepat dan daya tahan tinggi, cocok untuk mengetik dan gaming.',
      price: 899000,
      image: 'assets/Mechanical Keyboard.jpeg',
      category: 'Accessories',
      rating: 4.5,
      stock: 30,
    ),
    Product(
      id: 6,
      name: 'Mouse Wireless',
      description:
          'Mouse tanpa kabel dengan koneksi Bluetooth atau USB receiver, memberikan kebebasan gerak lebih luas.',
      price: 749000,
      image: 'assets/Mouse Wireless.jpeg',
      category: 'Accessories',
      rating: 4.7,
      stock: 35,
    ),
    Product(
      id: 7,
      name: '4K Monitor 27\"',
      description:
          'Monitor 4K IPS 27 inch, refresh rate 144Hz, menampilkan detail gambar tajam untuk kerja desain dan hiburan.',
      price: 5499000,
      image: 'assets/4K Monitor 27.jpeg',
      category: 'Electronics',
      rating: 4.8,
      stock: 12,
    ),
    Product(
      id: 8,
      name: 'Portable SSD 1TB',
      description: 'SSD eksternal 1TB dengan kecepatan baca 1050MB/s.',
      price: 1899000,
      image: 'assets/Portable SSD 1TB.jpeg',
      category: 'Storage',
      rating: 4.9,
      stock: 28,
    ),
  ];
}
