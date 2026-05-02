package com.example.studentcourse.repository;

import com.example.studentcourse.entity.Student;
import com.example.studentcourse.entity.StudentCourseDTO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    Optional<Student> findByEmail(String email);

    List<Student> findByCourseId(Long courseId);

    @Query("SELECT new com.example.studentcourse.entity.StudentCourseDTO(" +
           "CONCAT(s.firstName, ' ', s.lastName), s.email, s.age, " +
           "c.courseName, c.courseCode, c.department, c.credits) " +
           "FROM Student s INNER JOIN s.course c")
    List<StudentCourseDTO> findAllStudentsWithCourseDetails();

    @Query("SELECT new com.example.studentcourse.entity.StudentCourseDTO(" +
           "CONCAT(s.firstName, ' ', s.lastName), s.email, s.age, " +
           "c.courseName, c.courseCode, c.department, c.credits) " +
           "FROM Student s INNER JOIN s.course c WHERE c.id = :courseId")
    List<StudentCourseDTO> findStudentsByCourseIdWithDetails(@Param("courseId") Long courseId);
}
