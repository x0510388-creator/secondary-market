package com.exchange.controller;

import com.exchange.common.Result;
import com.exchange.entity.Category;
import com.exchange.entity.Product;
import com.exchange.entity.User;
import com.exchange.service.CategoryService;
import com.exchange.service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/product")
public class ProductController {

    @Resource
    private ProductService productService;

    @Resource
    private CategoryService categoryService;

    @GetMapping("/index")
    public String index(Model model) {
        model.addAttribute("hotList", productService.hotList());
        model.addAttribute("latestList", productService.latestList());
        model.addAttribute("categories", categoryService.listAll());
        return "index";
    }

    @GetMapping("/list")
    public String list(@RequestParam(required = false) String keyword,
                       @RequestParam(required = false) Long categoryId,
                       Model model) {
        List<Product> products = productService.search(keyword, categoryId, null);
        model.addAttribute("products", products);
        model.addAttribute("keyword", keyword);
        model.addAttribute("categories", categoryService.listAll());
        return "product-list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable("id") Long id, Model model) {
        model.addAttribute("product", productService.detail(id));
        return "product-detail";
    }

    @GetMapping("/publish")
    public String toPublish(Model model) {
        model.addAttribute("categories", categoryService.listAll());
        return "product-publish";
    }

    @PostMapping("/publish")
    @ResponseBody
    public Result<Void> publish(Product product, HttpSession session) {
        try {
            User user = (User) session.getAttribute("loginUser");
            product.setSellerId(user.getUserId());
            productService.publish(product);
            return Result.success(null);
        } catch (Exception e) {
            return Result.fail(e.getMessage());
        }
    }

    @GetMapping("/edit/{id}")
    public String toEdit(@PathVariable("id") Long id, Model model) {
        model.addAttribute("product", productService.detail(id));
        model.addAttribute("categories", categoryService.listAll());
        return "product-edit";
    }

    @PostMapping("/update")
    @ResponseBody
    public Result<Void> update(Product product) {
        productService.update(product);
        return Result.success(null);
    }

    @PostMapping("/delete/{id}")
    @ResponseBody
    public Result<Void> delete(@PathVariable("id") Long id) {
        productService.remove(id);
        return Result.success(null);
    }

    @PostMapping("/audit/{id}")
    @ResponseBody
    public Result<Void> audit(@PathVariable("id") Long id, @RequestParam Integer status) {
        productService.audit(id, status);
        return Result.success(null);
    }

    @GetMapping("/adminList")
    public String adminList(Model model) {
        model.addAttribute("products", productService.listAll());
        return "product-admin";
    }
}
