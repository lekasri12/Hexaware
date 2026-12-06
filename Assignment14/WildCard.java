
package Assignment14;

import java.util.ArrayList;
import java.util.List;

public class WildCard {

    // Wildcard method
    public static int calculateCapacity(
            List<? extends Course> courses) {

        int total = 0;

        for (Course c : courses) {
            total = total + c.getCapacity();
        }

        return total;
    }

    public static void main(String[] args) {

        List<Course> courses = new ArrayList<>();

        courses.add(new Course("Java", 30));
        courses.add(new Course("SQL", 25));
        courses.add(new Course("Python", 20));

        List<AdvancedCourse> advancedCourses =
                new ArrayList<>();

        advancedCourses.add(
                new AdvancedCourse("Spring Boot", 15));

        advancedCourses.add(
                new AdvancedCourse("Microservices", 10));

        System.out.println("Regular Course Capacity: "
                + calculateCapacity(courses));

        System.out.println("Advanced Course Capacity: "
                + calculateCapacity(advancedCourses));
    }
}
