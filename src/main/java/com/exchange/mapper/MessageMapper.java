package com.exchange.mapper;

import com.exchange.entity.Message;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface MessageMapper {
    int insert(Message message);

    List<Message> listByProduct(@Param("productId") Long productId);
}
