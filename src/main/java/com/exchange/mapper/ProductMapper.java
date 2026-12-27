package com.exchange.mapper;

import com.exchange.entity.Product;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface ProductMapper {
    int insert(Product product);

    int update(Product product);

    int updateStatus(@Param("productId") Long productId, @Param("status") Integer status);

    int deleteById(@Param("productId") Long productId);

    Product findById(@Param("productId") Long productId);

    List<Product> listCondition(@Param("keyword") String keyword,
                                @Param("categoryId") Long categoryId,
                                @Param("status") Integer status);

    List<Product> listHot();

    List<Product> listLatest();

    List<Product> listAll();
}
