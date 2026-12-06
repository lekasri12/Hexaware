package Assignment13;


import java.util.HashMap;

public class Main {

    public static void main(String[] args) {

        HashMap<Learner, String> learnerMap = new HashMap<>();

        Learner l1 = new Learner(101, "Rahul");
        Learner l2 = new Learner(102, "Priya");
        Learner l3 = new Learner(101, "Rahul Kumar");

        learnerMap.put(l1, "Present");
        learnerMap.put(l2, "Absent");
        learnerMap.put(l3, "Present");

        System.out.println("Learner Attendance:");

        learnerMap.forEach((k, v) ->
            System.out.println(k + " : " + v)
        );

        HashMap<Course, Integer> courseMap = new HashMap<>();

        Course c1 = new Course(1, "Java");
        Course c2 = new Course(2, "SQL");
        Course c3 = new Course(1, "Java Programming");

        courseMap.put(c1, 30);
        courseMap.put(c2, 25);
        courseMap.put(c3, 35);

        System.out.println("\nCourse Details:");

        courseMap.forEach((k, v) ->
            System.out.println(k + " : " + v + " learners")
        );
    }
}

