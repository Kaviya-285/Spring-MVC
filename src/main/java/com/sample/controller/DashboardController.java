package com.sample.controller;

import com.sample.model.User;
import com.sample.service.UserService;

import net.sf.jasperreports.engine.*;
import net.sf.jasperreports.engine.data.JRBeanCollectionDataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ClassPathResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class DashboardController {

    @Autowired
    private UserService userService;

    // ✅ 1. SHOW DASHBOARD PAGE
    @GetMapping("/dashboard")
    public String showDashboard(Model model) {
        model.addAttribute("employees", userService.getAllUsers());
        return "dashboard"; // dashboard.jsp
    }

    // ✅ 2. EXPORT PDF
    @GetMapping("/dashboard/export")
    public ResponseEntity<byte[]> exportToPdf() throws Exception {

        ClassPathResource resource =
                new ClassPathResource("reports/EmployeeReport.jrxml");

        JasperReport jasperReport =
                JasperCompileManager.compileReport(resource.getInputStream());

        List<User> employees = userService.getAllUsers();
        JRBeanCollectionDataSource dataSource =
                new JRBeanCollectionDataSource(employees);

        Map<String, Object> parameters = new HashMap<>();
        parameters.put("createdBy", "Admin");

        JasperPrint jasperPrint =
                JasperFillManager.fillReport(jasperReport, parameters, dataSource);

        byte[] pdf =
                JasperExportManager.exportReportToPdf(jasperPrint);

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "inline; filename=EmployeeReport.pdf")
                .contentType(MediaType.APPLICATION_PDF)
                .body(pdf);
    }
}