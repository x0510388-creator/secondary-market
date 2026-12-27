package com.exchange.service.impl;

import com.exchange.entity.Category;
import com.exchange.mapper.CategoryMapper;
import com.exchange.service.CategoryService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

@Service
public class CategoryServiceImpl implements CategoryService {

    @Resource
    private CategoryMapper categoryMapper;

    @Override
    public List<Category> listAll() {
        return categoryMapper.listAll();
    }
}
