import 'package:injectable/injectable.dart';
import 'package:lyqx_store/services/network/network_service.dart';
import 'package:lyqx_store/data/models/product.dart';

@lazySingleton
class ProductRepository {
  final NetworkService _network;

  ProductRepository(this._network);

  // @override
  Future<List<Product>> getAllProducts() async {
    final response = await _network.get(url: 'products');
    if (response is List) {
      return response.map((e) => Product.fromMap(e)).toList();
    }
    return [];
  }
}
