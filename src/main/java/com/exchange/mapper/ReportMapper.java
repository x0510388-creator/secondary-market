package com.exchange.mapper;

import com.exchange.entity.Report;
import java.util.List;

public interface ReportMapper {
    int insert(Report report);

    List<Report> listAll();
}
