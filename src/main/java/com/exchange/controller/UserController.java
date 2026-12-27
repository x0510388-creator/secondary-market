package com.exchange.controller;

import com.exchange.common.Result;
import com.exchange.entity.User;
import com.exchange.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Resource
    private UserService userService;

    @GetMapping("/toRegister")
    public String toRegister() {
        return "register";
    }

    @GetMapping("/toLogin")
    public String toLogin() {
        return "login";
    }

    @PostMapping("/register")
    @ResponseBody
    public Result<Void> register(User user) {
        try {
            userService.register(user);
            return Result.success(null);
        } catch (Exception e) {
            return Result.fail(e.getMessage());
        }
    }

    @PostMapping("/login")
    public String login(String username, String password, HttpSession session, Model model) {
        try {
            User user = userService.login(username, password);
            session.setAttribute("loginUser", user);
            return "redirect:/product/index";
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            return "login";
        }
    }

    @PostMapping("/disable/{id}")
    @ResponseBody
    public Result<Void> disable(@PathVariable("id") Long id) {
        userService.updateStatus(id, 1);
        return Result.success(null);
    }

    @PostMapping("/enable/{id}")
    @ResponseBody
    public Result<Void> enable(@PathVariable("id") Long id) {
        userService.updateStatus(id, 0);
        return Result.success(null);
    }

    @GetMapping("/list")
    public String list(Model model) {
        model.addAttribute("users", userService.listUsers());
        return "user-list";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/toLogin";
    }
}
