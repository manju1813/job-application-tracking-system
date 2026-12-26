<%@page import="com.jsp.job.tracking.entity.Company"%>
<%@page import="java.util.List"%>
<%@page import="com.jsp.job.tracking.entity.Job"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Job job = (Job) request.getAttribute("job");
    List<Company> companies =
        (List<Company>) request.getAttribute("companies");
    boolean edit = job != null && job.getId() != null;
%>

<html>
<head><title>Job</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<h2><%= edit ? "Edit Job" : "Add Job" %></h2>

<form action="${pageContext.request.contextPath}/jobs/save" method="post">

<% if (edit) { %>
<input type="hidden" name="jobId" value="<%= job.getId() %>">
<% } %>

Job Title:
<input type="text" name="jobTitle"
       value="<%= edit ? job.getJobTitle() : "" %>" required><br><br>

Company:
<select name="companyId" required>
<%
for (Company company : companies) {
    boolean selected = edit && job.getCompany() != null &&
                       job.getCompany().getId().equals(company.getId());
%>
<option value="<%= company.getId() %>"
        <%= selected ? "selected" : "" %>>
    <%= company.getCompanyName() %>
</option>
<%
}
%>
</select>
<br><br>

Location:
<input type="text" name="location"
       value="<%= edit ? job.getLocation() : "" %>"><br><br>

Experience:
<input type="text" name="experience"
       value="<%= edit ? job.getExperience() : "" %>"><br><br>

Salary:
<input type="text" name="salary"
       value="<%= edit ? job.getSalary() : "" %>"><br><br>

Job Type:
<input type="text" name="jobType"
       value="<%= edit ? job.getJobType() : "" %>"><br><br>

Description:<br>
<textarea name="description" rows="6" cols="50"><%= edit ? job.getDescription() : "" %></textarea>
<br><br>

Job URL:
<input type="text" name="jobUrl"
       value="<%= edit ? job.getJobUrl() : "" %>"><br><br>

Posted Date:
<input type="date" name="postedDate"
       value="<%= edit && job.getPostedDate() != null ? job.getPostedDate() : "" %>"><br><br>

Last Date:
<input type="date" name="lastDate"
       value="<%= edit && job.getLastDate() != null ? job.getLastDate() : "" %>"><br><br>

<button type="submit">Save Job</button>

</form>

</body>
</html>
