<%@page import="com.jsp.job.tracking.entity.User"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    User user = (User) session.getAttribute("loggedInUser");
%>
<html>
<head><title>Dashboard</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<h2>Welcome, <%= user.getName() %></h2>

<h3>Application Statistics</h3>

<table border="1" cellpadding="10">
<tr>
    <th>Total</th>
    <th>Applied</th>
    <th>Interview</th>
    <th>Selected</th>
    <th>Rejected</th>
</tr>
<tr>
    <td><%= request.getAttribute("total") %></td>
    <td><%= request.getAttribute("applied") %></td>
    <td><%= request.getAttribute("interview") %></td>
    <td><%= request.getAttribute("selected") %></td>
    <td><%= request.getAttribute("rejected") %></td>
</tr>
</table>

<br>

<a href="${pageContext.request.contextPath}/jobs/list">Browse Jobs</a> |
<a href="${pageContext.request.contextPath}/applications/my">My Applications</a> |
<a href="${pageContext.request.contextPath}/logout">Logout</a>

</body>
</html>
