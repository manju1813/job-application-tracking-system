<%@page import="com.jsp.job.tracking.entity.JobApplication"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<JobApplication> applications =
        (List<JobApplication>) request.getAttribute("applications");
%>

<html>
<head><title>My Applications</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<h2>My Applications</h2>

<form action="${pageContext.request.contextPath}/applications/filter" method="get">
<select name="status">
    <option value="ALL">All</option>
    <option value="APPLIED">Applied</option>
    <option value="INTERVIEW">Interview</option>
    <option value="SELECTED">Selected</option>
    <option value="REJECTED">Rejected</option>
</select>
<button type="submit">Filter</button>
</form>

<br>

<table border="1" cellpadding="8">
<tr>
    <th>Job</th>
    <th>Company</th>
    <th>Applied Date</th>
    <th>Status</th>
    <th>Interview Date</th>
    <th>Interview Time</th>
    <th>Notes</th>
</tr>

<%
for (JobApplication jobApplication : applications) {
%>

<tr>
    <td><%= jobApplication.getJob().getJobTitle() %></td>
    <td><%= jobApplication.getJob().getCompany().getCompanyName() %></td>
    <td><%= jobApplication.getAppliedDate() %></td>
    <td><%= jobApplication.getStatus() %></td>
    <td><%= jobApplication.getInterviewDate() == null ? "-" : jobApplication.getInterviewDate() %></td>
    <td><%= jobApplication.getInterviewTime() == null ? "-" : jobApplication.getInterviewTime() %></td>
    <td><%= jobApplication.getNotes() == null ? "-" : jobApplication.getNotes() %></td>
</tr>

<%
}
%>
</table>

<br>
<a href="${pageContext.request.contextPath}/dashboard">Dashboard</a> |
<a href="${pageContext.request.contextPath}/jobs/list">Browse Jobs</a> |
<a href="${pageContext.request.contextPath}/logout">Logout</a>

</body>
</html>
