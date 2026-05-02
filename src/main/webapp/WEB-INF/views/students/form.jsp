<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} - StudentCourse Manager</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: white; padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .navbar h1 { font-size: 20px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; }
        .container { max-width: 600px; margin: 40px auto; padding: 0 20px; }
        .form-card {
            background: white; border-radius: 12px; padding: 35px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .form-card h2 { color: #1e3c72; margin-bottom: 25px; font-size: 22px; }
        .form-group { margin-bottom: 18px; }
        label { display: block; margin-bottom: 6px; color: #555; font-size: 14px; font-weight: 600; }
        input[type="text"], input[type="email"], input[type="number"], select {
            width: 100%; padding: 10px 14px; border: 1.5px solid #ddd;
            border-radius: 6px; font-size: 14px; transition: border 0.3s;
        }
        input:focus, select:focus { outline: none; border-color: #2a5298; }
        .error { color: #e74c3c; font-size: 12px; margin-top: 4px; }
        .alert-danger {
            background: #f8d7da; color: #721c24; padding: 12px 15px;
            border-radius: 6px; margin-bottom: 20px; font-size: 14px;
        }
        .form-actions { display: flex; gap: 12px; margin-top: 25px; }
        .btn {
            padding: 11px 24px; border-radius: 6px; font-size: 14px;
            font-weight: 600; cursor: pointer; border: none; text-decoration: none;
            display: inline-block;
        }
        .btn-primary { background: #1e3c72; color: white; }
        .btn-primary:hover { background: #2a5298; }
        .btn-secondary { background: #6c757d; color: white; }
        .btn-secondary:hover { background: #5a6268; }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>📚 StudentCourse Manager</h1>
    <div>
        <a href="/">Home</a>
        <a href="/students">Students</a>
        <a href="/courses">Courses</a>
        <a href="/students/join">Join View</a>
    </div>
</nav>

<div class="container">
    <div class="form-card">
        <h2>${pageTitle}</h2>

        <c:if test="${not empty errorMessage}">
            <div class="alert-danger">${errorMessage}</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty student.id}">
                <c:set var="actionUrl" value="/students/edit/${student.id}" />
            </c:when>
            <c:otherwise>
                <c:set var="actionUrl" value="/students/add" />
            </c:otherwise>
        </c:choose>

        <form:form action="${actionUrl}" method="post" modelAttribute="student">
            <div class="form-group">
                <label>First Name *</label>
                <form:input path="firstName" type="text" placeholder="Enter first name" />
                <form:errors path="firstName" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Last Name *</label>
                <form:input path="lastName" type="text" placeholder="Enter last name" />
                <form:errors path="lastName" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Email *</label>
                <form:input path="email" type="email" placeholder="Enter email" />
                <form:errors path="email" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Age *</label>
                <form:input path="age" type="number" placeholder="Enter age" />
                <form:errors path="age" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Phone</label>
                <form:input path="phone" type="text" placeholder="Enter phone number" />
            </div>
            <div class="form-group">
                <label>Course *</label>
                <form:select path="course.id">
                    <form:option value="" label="-- Select Course --" />
                    <c:forEach var="course" items="${courses}">
                        <form:option value="${course.id}" label="${course.courseName} (${course.courseCode})" />
                    </c:forEach>
                </form:select>
                <form:errors path="course" cssClass="error" />
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${not empty student.id ? 'Update Student' : 'Add Student'}
                </button>
                <a href="/students" class="btn btn-secondary">Cancel</a>
            </div>
        </form:form>
    </div>
</div>
</body>
</html>
