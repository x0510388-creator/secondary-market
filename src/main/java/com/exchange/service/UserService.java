package com.exchange.service;

import com.exchange.entity.User;
import java.util.List;

public interface UserService {

    int register(User user);

    User login(String username, String password);

    int updateStatus(Long userId, Integer status);

    List<User> listUsers();
}
