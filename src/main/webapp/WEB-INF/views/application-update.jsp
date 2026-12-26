<%@page import="com.jsp.job.tracking.entity.ApplicationStatus"%>
<%@page import="com.jsp.job.tracking.entity.JobApplication"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    JobApplication jobApplication =
        (JobApplication) request.getAttribute("application");

    ApplicationStatus[] statuses =
        (ApplicationStatus[]) request.getAttribute("statuses");
%>

<html>
<head><title>Update Application</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<h2>Update Application</h2>

<p>
Candidate:
<%= jobApplication.getUser().getName() %>
</p>

<p>
Job:
<%= jobApplication.getJob().getJobTitle() %>
</p>

<form action="${pageContext.request.contextPath}/applications/update/<%= jobApplication.getId() %>"
      method="post">

Status:
<select name="status">

<%
for (ApplicationStatus status : statuses) {
%>
<option value="<%= status %>"
    <%= jobApplication.getStatus() == status ? "selected" : "" %>>
    <%= status %>
</option>
<%
}
%>

</select>

<br><br>

Interview Date:
<input type="date" name="interviewDate"
       value="<%= jobApplication.getInterviewDate() == null ? "" : jobApplication.getInterviewDate() %>">

<br><br>

Interview Time:
<input type="text" name="interviewTime"
       value="<%= jobApplication.getInterviewTime() == null ? "" : jobApplication.getInterviewTime() %>">

<br><br>

Notes:<br>
<textarea name="notes" rows="5" cols="50"><%= jobApplication.getNotes() == null ? "" : jobApplication.getNotes() %></textarea>

<br><br>

<button type="submit">Update Status</button>

</form>

</body>
</html>
