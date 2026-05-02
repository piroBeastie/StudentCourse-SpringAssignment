package com.example.studentcourse.service;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.repository.CourseRepository;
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
class CourseServiceTest {

    @Mock
    private CourseRepository courseRepository;

    @InjectMocks
    private CourseService courseService;

    private Course sampleCourse;

    @BeforeEach
    void setUp() {
        sampleCourse = new Course("Data Structures", "CS101", 4, "Computer Science");
        sampleCourse.setId(1L);
    }

    @Test
    void testGetAllCourses() {
        List<Course> courses = List.of(
            sampleCourse,
            new Course("Database Management", "CS102", 3, "Computer Science")
        );
        when(courseRepository.findAll()).thenReturn(courses);
        List<Course> result = courseService.getAllCourses();
        assertEquals(2, result.size());
        verify(courseRepository, times(1)).findAll();
    }

    @Test
    void testGetCourseById_Found() {
        when(courseRepository.findById(1L)).thenReturn(Optional.of(sampleCourse));
        Optional<Course> result = courseService.getCourseById(1L);
        assertTrue(result.isPresent());
        assertEquals("CS101", result.get().getCourseCode());
    }

    @Test
    void testGetCourseById_NotFound() {
        when(courseRepository.findById(99L)).thenReturn(Optional.empty());
        Optional<Course> result = courseService.getCourseById(99L);
        assertFalse(result.isPresent());
    }

    @Test
    void testSaveCourse_Success() {
        when(courseRepository.save(sampleCourse)).thenReturn(sampleCourse);
        Course saved = courseService.saveCourse(sampleCourse);
        assertNotNull(saved);
        assertEquals("Data Structures", saved.getCourseName());
        verify(courseRepository, times(1)).save(sampleCourse);
    }

    @Test
    void testSaveCourse_DuplicateThrowsException() {
        when(courseRepository.save(sampleCourse))
            .thenThrow(new DataIntegrityViolationException("Duplicate"));
        assertThrows(DataIntegrityViolationException.class, () -> courseService.saveCourse(sampleCourse));
    }

    @Test
    void testUpdateCourse_Success() {
        Course updated = new Course("Advanced DS", "CS101", 5, "Computer Science");
        when(courseRepository.findById(1L)).thenReturn(Optional.of(sampleCourse));
        when(courseRepository.save(any(Course.class))).thenReturn(sampleCourse);
        Course result = courseService.updateCourse(1L, updated);
        assertNotNull(result);
        verify(courseRepository, times(1)).save(any(Course.class));
    }

    @Test
    void testUpdateCourse_NotFound() {
        when(courseRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () ->
            courseService.updateCourse(99L, sampleCourse));
    }

    @Test
    void testDeleteCourse() {
        doNothing().when(courseRepository).deleteById(1L);
        courseService.deleteCourse(1L);
        verify(courseRepository, times(1)).deleteById(1L);
    }

    @Test
    void testGetCoursesByDepartment() {
        when(courseRepository.findByDepartment("Computer Science"))
            .thenReturn(List.of(sampleCourse));
        List<Course> result = courseService.getCoursesByDepartment("Computer Science");
        assertEquals(1, result.size());
        assertEquals("Computer Science", result.get(0).getDepartment());
    }
}
