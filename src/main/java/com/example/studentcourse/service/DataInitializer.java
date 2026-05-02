package com.example.studentcourse.service;

import com.example.studentcourse.entity.Course;
import com.example.studentcourse.entity.Student;
import com.example.studentcourse.repository.CourseRepository;
import com.example.studentcourse.repository.StudentRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DataInitializer.class);

    private final CourseRepository courseRepository;
    private final StudentRepository studentRepository;

    public DataInitializer(CourseRepository courseRepository, StudentRepository studentRepository) {
        this.courseRepository = courseRepository;
        this.studentRepository = studentRepository;
    }

    @Override
    public void run(String... args) {
        if (courseRepository.count() == 0) {
            Course c1  = courseRepository.save(new Course("Data Structures",    "CS101", 4, "Computer Science"));
            Course c2  = courseRepository.save(new Course("Database Management","CS102", 3, "Computer Science"));
            Course c3  = courseRepository.save(new Course("Operating Systems",  "CS103", 4, "Computer Science"));
            Course c4  = courseRepository.save(new Course("Web Development",    "CS104", 3, "Computer Science"));
            Course c5  = courseRepository.save(new Course("Machine Learning",   "CS105", 4, "Computer Science"));
            Course c6  = courseRepository.save(new Course("Calculus I",         "MA101", 4, "Mathematics"));
            Course c7  = courseRepository.save(new Course("Linear Algebra",     "MA102", 3, "Mathematics"));
            Course c8  = courseRepository.save(new Course("Physics I",          "PH101", 4, "Physics"));
            Course c9  = courseRepository.save(new Course("Technical Writing",  "EN101", 2, "English"));
            Course c10 = courseRepository.save(new Course("Microeconomics",     "EC101", 3, "Economics"));

            studentRepository.save(new Student("Arjun",  "Sharma", "arjun.sharma@email.com",  20, "9876543210", c1));
            studentRepository.save(new Student("Priya",  "Patel",  "priya.patel@email.com",   21, "9876543211", c2));
            studentRepository.save(new Student("Rahul",  "Verma",  "rahul.verma@email.com",   19, "9876543212", c3));
            studentRepository.save(new Student("Sneha",  "Gupta",  "sneha.gupta@email.com",   22, "9876543213", c4));
            studentRepository.save(new Student("Karan",  "Singh",  "karan.singh@email.com",   20, "9876543214", c5));
            studentRepository.save(new Student("Meera",  "Nair",   "meera.nair@email.com",    21, "9876543215", c6));
            studentRepository.save(new Student("Vikram", "Reddy",  "vikram.reddy@email.com",  23, "9876543216", c7));
            studentRepository.save(new Student("Ananya", "Joshi",  "ananya.joshi@email.com",  20, "9876543217", c8));
            studentRepository.save(new Student("Rohan",  "Mehta",  "rohan.mehta@email.com",   22, "9876543218", c9));
            studentRepository.save(new Student("Divya",  "Kumar",  "divya.kumar@email.com",   21, "9876543219", c10));

            log.info("Sample data loaded successfully!");
        }
    }
}
