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
        input[type="text"], input[type="number"] {
            width: 100%; padding: 10px 14px; border: 1.5px solid #ddd;
            border-radius: 6px; font-size: 14px; transition: border 0.3s;
        }
        input:focus { outline: none; border-color: #2a5298; }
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
            <c:when test="${not empty course.id}">
                <c:set var="actionUrl" value="/courses/edit/${course.id}" />
            </c:when>
            <c:otherwise>
                <c:set var="actionUrl" value="/courses/add" />
            </c:otherwise>
        </c:choose>

        <form:form action="${actionUrl}" method="post" modelAttribute="course">
            <div class="form-group">
                <label>Course Name *</label>
                <form:input path="courseName" type="text" placeholder="e.g. Data Structures" />
                <form:errors path="courseName" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Course Code *</label>
                <form:input path="courseCode" type="text" placeholder="e.g. CS101" />
                <form:errors path="courseCode" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Credits *</label>
                <form:input path="credits" type="number" placeholder="e.g. 3" />
                <form:errors path="credits" cssClass="error" />
            </div>
            <div class="form-group">
                <label>Department</label>
                <form:input path="department" type="text" placeholder="e.g. Computer Science" />
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${not empty course.id ? 'Update Course' : 'Add Course'}
                </button>
                <a href="/courses" class="btn btn-secondary">Cancel</a>
            </div>
        </form:form>
    </div>
</div>
</body>
</html>
