package com.demo.bt2.controller;

import com.demo.bt2.Student;
import jakarta.servlet.http.HttpServlet;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.ArrayList;
import java.util.List;

@Controller
public class ReportController {
    @GetMapping("/report")
    public String showReport(Model model) {
        List<Student> list = new ArrayList<>();
        list.add(new Student("Sơn Việt", 9.0,"MAI SON VIET"));
        list.add(new Student("Văn An", 4.5,"NGUYEN VAN AN"));

        model.addAttribute("studentList", list);
        return "report"; // Spring sẽ forward tới /WEB-INF/views/report.jsp
    }
}

