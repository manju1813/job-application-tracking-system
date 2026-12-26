<%@page import="com.jsp.job.tracking.entity.Company"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Company company = (Company) request.getAttribute("company");
    boolean edit = company != null;
%>

<html>
<head><title>Company</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<h2><%= edit ? "Edit Company" : "Add Company" %></h2>

<form action="${pageContext.request.contextPath}/companies/save" method="post">

<% if (edit) { %>
<input type="hidden" name="companyId"
       value="<%= company.getId() %>">
<% } %>

Company Name:
<input type="text" name="companyName"
       value="<%= edit ? company.getCompanyName() : "" %>" required><br><br>

Location:
<input type="text" name="location"
       value="<%= edit ? company.getLocation() : "" %>"><br><br>

Website:
<input type="text" name="website"
       value="<%= edit ? company.getWebsite() : "" %>"><br><br>

Industry:
<input type="text" name="industry"
       value="<%= edit ? company.getIndustry() : "" %>"><br><br>

<button type="submit">Save</button>

</form>

<br>
<a href="${pageContext.request.contextPath}/companies">Back</a>

</body>
</html>
