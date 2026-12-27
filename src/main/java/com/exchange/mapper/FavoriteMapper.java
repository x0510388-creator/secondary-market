package com.exchange.mapper;

import com.exchange.entity.Favorite;
import org.apache.ibatis.annotations.Param;

public interface FavoriteMapper {
    int insert(Favorite favorite);

    int delete(@Param("userId") Long userId, @Param("productId") Long productId);

    int countByProduct(@Param("productId") Long productId);
}
