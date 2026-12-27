package com.exchange.service.impl;

import com.exchange.entity.Product;
import com.exchange.mapper.FavoriteMapper;
import com.exchange.mapper.ProductMapper;
import com.exchange.service.ProductService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@Service
public class ProductServiceImpl implements ProductService {

    @Resource
    private ProductMapper productMapper;

    @Resource
    private FavoriteMapper favoriteMapper;

    @Override
    public int publish(Product product) {
        product.setStatus(0);
        product.setViewCount(0);
        product.setFavoriteCount(0);
        product.setDeleted(0);
        product.setPublishTime(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
        return productMapper.insert(product);
    }

    @Override
    public int update(Product product) {
        return productMapper.update(product);
    }

    @Override
    public int remove(Long productId) {
        return productMapper.deleteById(productId);
    }

    @Override
    public Product detail(Long productId) {
        Product product = productMapper.findById(productId);
        if (product != null) {
            product.setViewCount(product.getViewCount() == null ? 1 : product.getViewCount() + 1);
            productMapper.updateStatus(productId, product.getStatus());
            product.setFavoriteCount(favoriteMapper.countByProduct(productId));
        }
        return product;
    }

    @Override
    public List<Product> search(String keyword, Long categoryId, Integer status) {
        return productMapper.listCondition(keyword, categoryId, status);
    }

    @Override
    public List<Product> hotList() {
        return productMapper.listHot();
    }

    @Override
    public List<Product> latestList() {
        return productMapper.listLatest();
    }

    @Override
    public int audit(Long productId, Integer status) {
        return productMapper.updateStatus(productId, status);
    }

    @Override
    public List<Product> listAll() {
        return productMapper.listAll();
    }
}
