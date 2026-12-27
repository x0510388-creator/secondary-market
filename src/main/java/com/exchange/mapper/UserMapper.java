package com.exchange.mapper;

import com.exchange.entity.User;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface UserMapper {
    int insert(User user);

    User findByUsername(@Param("username") String username);

    int updateStatus(@Param("userId") Long userId, @Param("status") Integer status);

    List<User> listAll();
}
