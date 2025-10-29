import 'package:app_test_fiap/app/core/client/api_client.dart';
import 'package:app_test_fiap/app/core/network/response_types/response.dart';
import 'package:app_test_fiap/app/features/home/model/product_model.dart';
import 'package:app_test_fiap/app/features/home/services/products/products_service.dart';

class ProductsServiceRemote implements ProductsService {

  @override
  Future<({Response result, List<ProductModel> products})> getProducts() async {
    final result = await ApiClient.client.get('/api/v1/products');

    final data = result.data as List;
    final products = data.map((e) => ProductModel.fromJson(e)).toList();

    return (result: const Success(), products: products);
  }

  @override
  Future<({Response result, ProductModel? product})> createProduct(ProductModel product) async {
    final result = await ApiClient.client.post(
      '/api/v1/products',
       data: product.toCreateJson() 
    );

    if (result.statusCode == 201) {
      return (product: product, result: const Success());
    }

    return (
      product: null,
      result: const GeneralFailure(message: 'Erro idefinido'),
    );
  }

  @override
  Future<({Response result, bool success})> deleteProduct(int id) {
    // TODO: implement deleteProduct
    throw UnimplementedError();
  }

  @override
  Future<({Response result, ProductModel? product})> getProduct(int id) {
    // TODO: implement getProduct
    throw UnimplementedError();
  }

  @override
  Future<({Response result, ProductModel? product})> updateProduct(
      int id, ProductModel product) {
    // TODO: implement updateProduct
    throw UnimplementedError();
  }
}
