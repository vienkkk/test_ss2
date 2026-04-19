<%@ page contentType="text/html;charset=UTF-8" language="java"
         import="java.util.List, com.demo.bt2.Student" %>

<%!
    // Biến đếm toàn cục — dùng chung cho tất cả request
    private int requestCounter = 0;
%>

<html>
<head>
    <!-- Tiêu đề trang báo cáo -->
    <title>Báo cáo điểm</title>
</head>
<body>

<%
    requestCounter++;
    List<Student> list = (List<Student>) request.getAttribute("studentList");
    String title = (String) request.getAttribute("reportTitle");
%>

<h1><%= title %></h1>
<p>Lượt xem trang (LỖI tiềm ẩn): <%= requestCounter %></p>

<table border="1">
    <tr>
        <th>STT</th>
        <th>Họ tên</th>
        <th>Điểm</th>
        <th>Xếp loại</th>
    </tr>

    <%
        // Xử lý logic xếp loại ngay trong View
        for (int i = 0; i < list.size(); i++) {
            Student sv = list.get(i);
            String rank;
            if (sv.getScore() >= 90) {
                rank = "Xuất sắc";
            } else if (sv.getScore() >= 80) {
                rank = "Giỏi";
            } else if (sv.getScore() >= 70) {
                rank = "Khá";
            } else if (sv.getScore() >= 60) {
                rank = "Trung bình khá";
            } else if (sv.getScore() >= 50) {
                rank = "Trung bình";
            } else {
                rank = "Yếu";
            }
    %>
    <tr>
        <td><%= i + 1 %></td>
        <td><%= sv.getFullName() %></td>
        <td><%= sv.getScore()%>;</td>
        <td><%= rank %></td>
    </tr>
    <%
        }
    %>
</table>

</body>
</html>
