<%@page import="com.jsp.job.tracking.entity.Job"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
    String keyword = (String) request.getAttribute("keyword");
%>

<html>
<head><title>Jobs</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<h2>Available Jobs</h2>

<form action="${pageContext.request.contextPath}/jobs/search" method="get">
    <input type="text" name="keyword"
           placeholder="Search job, company or location"
           value="<%= keyword == null ? "" : keyword %>">
    <button type="submit">Search</button>
</form>

<br>

<%
    if (jobs != null && !jobs.isEmpty()) {
        for (Job job : jobs) {
%>

<div class="job-card">
    <h3><%= job.getJobTitle() %></h3>
    <p>Company: <%= job.getCompany().getCompanyName() %></p>
    <p>Location: <%= job.getLocation() %></p>
    <p>Experience: <%= job.getExperience() %></p>
    <p>Salary: <%= job.getSalary() %></p>

    <a href="${pageContext.request.contextPath}/jobs/view?id=<%= job.getId() %>">
        View Details
    </a>
</div>

<%
        }
    } else {
%>

<p>No jobs found.</p>

<%
    }
%>

<br>
<a href="${pageContext.request.contextPath}/dashboard">Dashboard</a> |
<a href="${pageContext.request.contextPath}/applications/my">My Applications</a> |
<a href="${pageContext.request.contextPath}/logout">Logout</a>

</body>
</html>
