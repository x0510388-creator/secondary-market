package com.exchange.service;

import com.exchange.entity.Product;
import java.util.List;

public interface ProductService {

    int publish(Product product);

    int update(Product product);

    int remove(Long productId);

    Product detail(Long productId);

    List<Product> search(String keyword, Long categoryId, Integer status);

    List<Product> hotList();

    List<Product> latestList();

    int audit(Long productId, Integer status);

    List<Product> listAll();
}
