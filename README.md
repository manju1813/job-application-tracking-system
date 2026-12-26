Job Application Tracking System

A Java-based web application developed using Spring MVC, Hibernate, JSP and PostgreSQL to simplify job recruitment and application management.

The system provides separate functionalities for Admin and Job Seekers, allowing administrators to manage companies, job postings and applications while job seekers can explore available jobs and track their application progress.

🚀 Features

Admin Module

* Admin login and authentication.
* Add, update and delete companies.
* Create and manage job postings.
* View job applications.
* Manage applicant details.
* Update application statuses.
* Schedule interviews and maintain recruiter notes.

Job Seeker Module

* User registration and login.
* Browse available job opportunities.
* Search and view job details.
* Apply for available jobs.
* View submitted applications.
* Track application status.
* View interview information.

🛠️ Technologies Used

Category| Technologies
Programming Language| Java 17
Backend| Spring MVC 6
ORM| Hibernate 6
Persistence| JPA, JPQL
Frontend| JSP, HTML, CSS, JavaScript
Database| PostgreSQL
Build Tool| Maven
Server| Apache Tomcat 10.1+
Libraries| Lombok

🏗️ Project Architecture

The application follows a layered architecture.

* Controller Layer: Handles HTTP requests and responses.
* Service Layer: Contains application business logic.
* DAO Layer: Handles database operations.
* Entity Layer: Represents database entities using JPA.
* View Layer: JSP pages display application data.

Architecture Flow

Controller → Service → DAO → PostgreSQL

🗄️ Database Configuration

1. Install PostgreSQL.
2. Create a database for the application.
3. Configure the database connection in:

"src/main/resources/META-INF/persistence.xml"

4. Configure your PostgreSQL username and password locally.

Note: The actual "persistence.xml" file is excluded from this public repository to prevent database credentials from being exposed. You must create your own local configuration before running the application.

⚙️ Installation and Setup

Prerequisites

* JDK 17
* Apache Maven
* PostgreSQL
* Apache Tomcat 10.1 or later
* Eclipse IDE (recommended)

Steps

1. Clone the repository

git clone https://github.com/manju1813/job-application-tracking-system.git

2. Navigate to the project directory

cd job-application-tracking-system

3. Configure PostgreSQL

Create your database and configure the connection in your local "persistence.xml".

4. Build the project

mvn clean package

5. Deploy the application

Deploy the generated WAR file from the "target" directory to Apache Tomcat 10.1 or later.

Start the Tomcat server and access the application through your browser.

🔄 Application Workflow

1. Admin logs into the application.
2. Admin adds companies.
3. Admin creates job postings.
4. Job seekers register and log in.
5. Job seekers browse and search available jobs.
6. Job seekers apply for jobs.
7. Applications receive an initial Applied status.
8. Admin reviews submitted applications.
9. Admin updates application statuses to Interview, Selected or Rejected.
10. Job seekers track their application progress.

📌 Application Statuses

* Applied
* Interview
* Selected
* Rejected

🔐 Security Note

Database credentials and personal configuration files should never be committed to a public repository.

Use your own local database credentials when configuring the application.

👨‍💻 Developer

Manjunatha K S

GitHub: https://github.com/manju1813

📂 Repository

https://github.com/manju1813/job-application-tracking-system



\## 📸 Application Screenshots



\### Login Page

!\[Login Page](screenshots/login.png)



\### Registration Page

!\[Registration Page](screenshots/register.png)



\### User Dashboard

!\[User Dashboard](screenshots/dashboard.png)



\### Job Listings

!\[Job Listings](screenshots/job-list.png)



\### Admin Dashboard

!\[Admin Dashboard](screenshots/admin-dashboard.png)

