package com.exchange.controller;

import com.exchange.common.Result;
import com.exchange.entity.*;
import com.exchange.mapper.FavoriteMapper;
import com.exchange.mapper.MessageMapper;
import com.exchange.mapper.ReportMapper;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpSession;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/extend")
public class ExtensionController {

    @Resource
    private FavoriteMapper favoriteMapper;
    @Resource
    private MessageMapper messageMapper;
    @Resource
    private ReportMapper reportMapper;

    @PostMapping("/favorite/add")
    @ResponseBody
    public Result<Void> addFavorite(Long productId, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        Favorite favorite = new Favorite();
        favorite.setUserId(user.getUserId());
        favorite.setProductId(productId);
        favorite.setCreateTime(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
        favoriteMapper.insert(favorite);
        return Result.success(null);
    }

    @PostMapping("/favorite/remove")
    @ResponseBody
    public Result<Void> removeFavorite(Long productId, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        favoriteMapper.delete(user.getUserId(), productId);
        return Result.success(null);
    }

    @GetMapping("/message/list/{productId}")
    @ResponseBody
    public Result<List<Message>> listMessage(@PathVariable Long productId) {
        return Result.success(messageMapper.listByProduct(productId));
    }

    @PostMapping("/message/post")
    @ResponseBody
    public Result<Void> postMessage(Message message, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        message.setSenderId(user.getUserId());
        message.setIsRead(0);
        message.setCreateTime(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
        messageMapper.insert(message);
        return Result.success(null);
    }

    @PostMapping("/report/submit")
    @ResponseBody
    public Result<Void> submitReport(Report report, HttpSession session) {
        User user = (User) session.getAttribute("loginUser");
        report.setReporterId(user.getUserId());
        report.setStatus(0);
        reportMapper.insert(report);
        return Result.success(null);
    }

    @GetMapping("/report/list")
    public String reportList(org.springframework.ui.Model model) {
        model.addAttribute("reports", reportMapper.listAll());
        return "report-list";
    }
}
