<%@page import="com.jsp.job.tracking.entity.User"%>
<%@page import="com.jsp.job.tracking.entity.Job"%>
<%@ page contentType="text/html;charset=UTF-8"%>

<%
Job job = (Job) request.getAttribute("job");
String error = (String) request.getAttribute("error");
String success = (String) request.getAttribute("success");
User loggedInUser = (User) session.getAttribute("loggedInUser");
%>

<html>
<head>
<title>Job Details</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

	<%
	if (error != null) {
	%>
	<p style="color: red;"><%=error%></p>
	<%
}
if (success != null) {
%>
	<p style="color: green;"><%=success%></p>
	<%
}
%>

	<h2><%=job.getJobTitle()%></h2>

	<p>
		<b>Company:</b>
		<%=job.getCompany().getCompanyName()%></p>
	<p>
		<b>Location:</b>
		<%=job.getLocation()%></p>
	<p>
		<b>Experience:</b>
		<%=job.getExperience()%></p>
	<p>
		<b>Salary:</b>
		<%=job.getSalary()%></p>
	<p>
		<b>Job Type:</b>
		<%=job.getJobType()%></p>
	<p>
		<b>Posted Date:</b>
		<%=job.getPostedDate()%></p>
	<p>
		<b>Last Date:</b>
		<%=job.getLastDate()%></p>
	<p>
		<b>Description:</b><br><%=job.getDescription()%></p>

	<%
	if (loggedInUser != null && loggedInUser.getRole().name().equals("JOB_SEEKER")) {
	%>

	<a
		href="${pageContext.request.contextPath}/applications/apply?jobId=<%= job.getId() %>">
		APPLY NOW </a>

	<%
}
%>

	<br>
	<br>
	<a href="${pageContext.request.contextPath}/jobs/list">Back to Jobs</a>

</body>
</html>
