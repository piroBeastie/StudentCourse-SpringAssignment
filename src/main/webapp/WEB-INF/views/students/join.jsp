<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Join View - StudentCourse Manager</title>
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
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }
        .page-header { margin-bottom: 20px; }
        .page-header h2 { color: #1e3c72; font-size: 26px; }
        .page-header p { color: #666; margin-top: 6px; font-size: 14px; }
        .query-box {
            background: #1e3c72; color: #a8d8f0; padding: 15px 20px;
            border-radius: 8px; font-family: monospace; font-size: 13px;
            margin-bottom: 25px; line-height: 1.7;
        }
        .query-box span { color: #ffd700; }
        .table-card {
            background: white; border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08); overflow: hidden;
        }
        table { width: 100%; border-collapse: collapse; }
        th {
            background: #1e3c72; color: white; padding: 14px 16px;
            text-align: left; font-size: 13px;
        }
        td { padding: 12px 16px; border-bottom: 1px solid #eee; font-size: 13px; color: #333; }
        tr:hover td { background: #f8f9ff; }
        tr:last-child td { border-bottom: none; }
        .badge {
            padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600;
        }
        .badge-green { background: #d1fae5; color: #065f46; }
        .badge-purple { background: #ede9fe; color: #5b21b6; }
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
        <h2>🔗 Students with Course Details (Inner Join)</h2>
        <p>This view is generated using a custom JPQL INNER JOIN query between Students and Courses tables.</p>
    </div>

    <div class="query-box">
        <span>SELECT</span> s.firstName, s.lastName, s.email, s.age, c.courseName, c.courseCode, c.department, c.credits<br>
        <span>FROM</span> Student s <span>INNER JOIN</span> s.course c
    </div>

    <div class="table-card">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Student Name</th>
                    <th>Email</th>
                    <th>Age</th>
                    <th>Course Name</th>
                    <th>Course Code</th>
                    <th>Department</th>
                    <th>Credits</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${studentCourseList}" varStatus="status">
                    <tr>
                        <td>${status.count}</td>
                        <td>${item.studentName}</td>
                        <td>${item.email}</td>
                        <td>${item.age}</td>
                        <td><span class="badge badge-green">${item.courseName}</span></td>
                        <td><span class="badge badge-purple">${item.courseCode}</span></td>
                        <td>${item.department}</td>
                        <td>${item.credits}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
