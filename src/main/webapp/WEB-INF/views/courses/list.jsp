<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Courses - StudentCourse Manager</title>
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
        .container { max-width: 1000px; margin: 30px auto; padding: 0 20px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .page-header h2 { color: #1e3c72; font-size: 26px; }
        .btn {
            padding: 10px 20px; border-radius: 6px; text-decoration: none;
            font-size: 14px; font-weight: 600; display: inline-block; cursor: pointer; border: none;
        }
        .btn-primary { background: #1e3c72; color: white; }
        .btn-primary:hover { background: #2a5298; }
        .btn-warning { background: #f39c12; color: white; }
        .btn-warning:hover { background: #d68910; }
        .btn-danger { background: #e74c3c; color: white; }
        .btn-danger:hover { background: #c0392b; }
        .btn-sm { padding: 6px 14px; font-size: 13px; }
        .alert { padding: 12px 18px; border-radius: 6px; margin-bottom: 20px; font-size: 14px; }
        .alert-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .alert-danger { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .table-card { background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); overflow: hidden; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #1e3c72; color: white; padding: 14px 16px; text-align: left; font-size: 14px; }
        td { padding: 13px 16px; border-bottom: 1px solid #eee; font-size: 14px; color: #333; }
        tr:hover td { background: #f8f9ff; }
        tr:last-child td { border-bottom: none; }
        .badge { padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .badge-orange { background: #fef3c7; color: #92400e; }
        .credit-pill {
            background: #dbeafe; color: #1e40af; padding: 4px 12px;
            border-radius: 20px; font-size: 13px; font-weight: 600;
        }
        .empty-state { text-align: center; padding: 50px; color: #888; }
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
    <div class="page-header">
        <h2>📖 All Courses</h2>
        <a href="/courses/add" class="btn btn-primary">+ Add Course</a>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <div class="table-card">
        <c:choose>
            <c:when test="${not empty courses}">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Course Name</th>
                            <th>Course Code</th>
                            <th>Department</th>
                            <th>Credits</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="course" items="${courses}" varStatus="status">
                            <tr>
                                <td>${status.count}</td>
                                <td>${course.courseName}</td>
                                <td><span class="badge badge-orange">${course.courseCode}</span></td>
                                <td>${course.department}</td>
                                <td><span class="credit-pill">${course.credits} Credits</span></td>
                                <td>
                                    <a href="/courses/edit/${course.id}" class="btn btn-warning btn-sm">Edit</a>
                                    <a href="/courses/delete/${course.id}" class="btn btn-danger btn-sm"
                                       onclick="return confirm('Delete this course?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <p>No courses found. <a href="/courses/add">Add one now!</a></p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>
