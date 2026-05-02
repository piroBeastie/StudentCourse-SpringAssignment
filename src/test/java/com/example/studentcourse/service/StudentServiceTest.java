package com.example.studentcourse.service;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.entity.Student;
import com.example.studentcourse.entity.StudentCourseDTO;
import com.example.studentcourse.repository.StudentRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.dao.DataIntegrityViolationException;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class StudentServiceTest {

    @Mock
    private StudentRepository studentRepository;

    @InjectMocks
    private StudentService studentService;

    private Student sampleStudent;
    private Course sampleCourse;

    @BeforeEach
    void setUp() {
        sampleCourse = new Course("Data Structures", "CS101", 4, "Computer Science");
        sampleCourse.setId(1L);
        sampleStudent = new Student("Arjun", "Sharma", "arjun@email.com", 20, "9876543210", sampleCourse);
        sampleStudent.setId(1L);
    }

    @Test
    void testGetAllStudents() {
        List<Student> students = List.of(
            sampleStudent,
            new Student("Priya", "Patel", "priya@email.com", 21, "9876543211", sampleCourse)
        );
        when(studentRepository.findAll()).thenReturn(students);
        List<Student> result = studentService.getAllStudents();
        assertEquals(2, result.size());
        verify(studentRepository, times(1)).findAll();
    }

    @Test
    void testGetStudentById_Found() {
        when(studentRepository.findById(1L)).thenReturn(Optional.of(sampleStudent));
        Optional<Student> result = studentService.getStudentById(1L);
        assertTrue(result.isPresent());
        assertEquals("arjun@email.com", result.get().getEmail());
    }

    @Test
    void testGetStudentById_NotFound() {
        when(studentRepository.findById(99L)).thenReturn(Optional.empty());
        Optional<Student> result = studentService.getStudentById(99L);
        assertFalse(result.isPresent());
    }

    @Test
    void testSaveStudent_Success() {
        when(studentRepository.save(sampleStudent)).thenReturn(sampleStudent);
        Student saved = studentService.saveStudent(sampleStudent);
        assertNotNull(saved);
        assertEquals("Arjun", saved.getFirstName());
        verify(studentRepository, times(1)).save(sampleStudent);
    }

    @Test
    void testSaveStudent_DuplicateEmailThrowsException() {
        when(studentRepository.save(sampleStudent))
            .thenThrow(new DataIntegrityViolationException("Duplicate email"));
        assertThrows(DataIntegrityViolationException.class, () -> studentService.saveStudent(sampleStudent));
    }

    @Test
    void testUpdateStudent_Success() {
        Student updated = new Student("Arjun", "Kumar", "arjun@email.com", 21, "9876543210", sampleCourse);
        when(studentRepository.findById(1L)).thenReturn(Optional.of(sampleStudent));
        when(studentRepository.save(any(Student.class))).thenReturn(sampleStudent);
        Student result = studentService.updateStudent(1L, updated);
        assertNotNull(result);
        verify(studentRepository, times(1)).save(any(Student.class));
    }

    @Test
    void testUpdateStudent_NotFound() {
        when(studentRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () ->
            studentService.updateStudent(99L, sampleStudent));
    }

    @Test
    void testDeleteStudent() {
        doNothing().when(studentRepository).deleteById(1L);
        studentService.deleteStudent(1L);
        verify(studentRepository, times(1)).deleteById(1L);
    }

    @Test
    void testGetAllStudentsWithCourseDetails() {
        List<StudentCourseDTO> dtos = List.of(
            new StudentCourseDTO("Arjun Sharma", "arjun@email.com", 20,
                "Data Structures", "CS101", "Computer Science", 4)
        );
        when(studentRepository.findAllStudentsWithCourseDetails()).thenReturn(dtos);
        List<StudentCourseDTO> result = studentService.getAllStudentsWithCourseDetails();
        assertEquals(1, result.size());
        assertEquals("Arjun Sharma", result.get(0).getStudentName());
    }

    @Test
    void testGetStudentsByCourse() {
        when(studentRepository.findByCourseId(1L)).thenReturn(List.of(sampleStudent));
        List<Student> result = studentService.getStudentsByCourse(1L);
        assertEquals(1, result.size());
        assertEquals("Arjun", result.get(0).getFirstName());
    }
}
