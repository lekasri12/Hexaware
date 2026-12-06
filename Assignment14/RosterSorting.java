
package Assignment14;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;

public class RosterSorting {

    public static void main(String[] args) {

        ArrayList<Learner> learners = new ArrayList<>();

        learners.add(new Learner(101, "Rahul", false, 1, "Java", 85));
        learners.add(new Learner(102, "Priya", true, 2, "SQL", 90));
        learners.add(new Learner(103, "Amit", false, 3, "Java", 95));
        learners.add(new Learner(104, "Sneha", true, 4, "SQL", 90));
        learners.add(new Learner(105, "Karan", true, 5, "Java", 85));
        learners.add(new Learner(106, "Arun", false, 6, "Java", 95));

        System.out.println("NATURAL ORDER - COMPARABLE");

        Collections.sort(learners);

        learners.forEach(l -> System.out.println(l));

        System.out.println("\nCUSTOM ORDER - COMPARATOR");

        Comparator<Learner> comp =
                Comparator.comparing(Learner::getCourseName)
                .thenComparing(
                    Comparator.comparingInt(Learner::getScore).reversed()
                )
                .thenComparing(Learner::getLearnerName);

        learners.sort(comp);

        learners.forEach(l -> System.out.println(l));
    }
}
