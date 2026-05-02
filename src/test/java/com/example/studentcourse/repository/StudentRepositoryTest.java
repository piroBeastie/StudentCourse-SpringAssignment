package com.example.studentcourse.repository;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.entity.Student;
import com.example.studentcourse.entity.StudentCourseDTO;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class StudentRepositoryTest {

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private CourseRepository courseRepository;

    private Course testCourse;

    @BeforeEach
    void setUp() {
        testCourse = courseRepository.save(
            new Course("Test Course", "TC101", 3, "Testing Dept"));
    }

    @Test
    void testSaveAndFindStudent() {
        Student student = new Student("Test", "User", "test@email.com", 20, "1234567890", testCourse);
        Student saved = studentRepository.save(student);
        assertNotNull(saved.getId());
        assertEquals("test@email.com", saved.getEmail());
    }

    @Test
    void testFindByEmail() {
        studentRepository.save(new Student("John", "Doe", "john@email.com", 22, "1111111111", testCourse));
        Optional<Student> found = studentRepository.findByEmail("john@email.com");
        assertTrue(found.isPresent());
        assertEquals("John", found.get().getFirstName());
    }

    @Test
    void testFindByCourseId() {
        studentRepository.save(new Student("Jane", "Smith", "jane@email.com", 21, "2222222222", testCourse));
        List<Student> students = studentRepository.findByCourseId(testCourse.getId());
        assertFalse(students.isEmpty());
    }

    @Test
    void testFindAllStudentsWithCourseDetails_InnerJoin() {
        studentRepository.save(new Student("Alice", "Brown", "alice@email.com", 20, "3333333333", testCourse));
        List<StudentCourseDTO> results = studentRepository.findAllStudentsWithCourseDetails();
        assertFalse(results.isEmpty());
        assertEquals("Alice Brown", results.get(0).getStudentName());
        assertEquals("TC101", results.get(0).getCourseCode());
    }
}
