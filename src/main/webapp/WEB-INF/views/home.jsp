<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Course Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: white; padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        .navbar h1 { font-size: 22px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 15px; }
        .navbar a:hover { text-decoration: underline; }
        .hero {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: white; text-align: center; padding: 80px 20px;
        }
        .hero h2 { font-size: 42px; margin-bottom: 15px; }
        .hero p { font-size: 18px; opacity: 0.9; margin-bottom: 30px; }
        .btn {
            display: inline-block; padding: 12px 28px; border-radius: 6px;
            text-decoration: none; font-size: 15px; font-weight: 600;
            margin: 8px; transition: all 0.3s;
        }
        .btn-white { background: white; color: #1e3c72; }
        .btn-white:hover { background: #e8e8e8; }
        .btn-outline { border: 2px solid white; color: white; }
        .btn-outline:hover { background: white; color: #1e3c72; }
        .cards { display: flex; justify-content: center; gap: 30px; padding: 60px 20px; flex-wrap: wrap; }
        .card {
            background: white; border-radius: 12px; padding: 35px 30px;
            width: 300px; text-align: center; box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s;
        }
        .card:hover { transform: translateY(-5px); }
        .card-icon { font-size: 48px; margin-bottom: 15px; }
        .card h3 { font-size: 20px; color: #1e3c72; margin-bottom: 10px; }
        .card p { color: #666; margin-bottom: 20px; line-height: 1.6; }
        .btn-primary { background: #1e3c72; color: white; }
        .btn-primary:hover { background: #2a5298; }
        .footer { text-align: center; padding: 20px; color: #888; background: #fff; margin-top: 20px; }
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

<div class="hero">
    <h2>Student Course Management</h2>
    <p>Manage students and courses efficiently with full CRUD operations</p>
    <a href="/students" class="btn btn-white">View Students</a>
    <a href="/courses" class="btn btn-outline">View Courses</a>
</div>

<div class="cards">
    <div class="card">
        <div class="card-icon">🎓</div>
        <h3>Students</h3>
        <p>Add, view, and update student records. Assign students to courses easily.</p>
        <a href="/students" class="btn btn-primary">Manage Students</a>
    </div>
    <div class="card">
        <div class="card-icon">📖</div>
        <h3>Courses</h3>
        <p>Create and manage course details including credits and department info.</p>
        <a href="/courses" class="btn btn-primary">Manage Courses</a>
    </div>
    <div class="card">
        <div class="card-icon">🔗</div>
        <h3>Join View</h3>
        <p>View combined student and course data using an inner join query.</p>
        <a href="/students/join" class="btn btn-primary">View Join Data</a>
    </div>
</div>

<div class="footer">
    <p>Student Course Management System &copy; 2024 | Built with Spring Boot</p>
</div>
</body>
</html>
