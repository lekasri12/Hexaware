
package Assignment14;

import java.util.TreeSet;
import java.util.Comparator;

public class TreeSett {

    public static void main(String[] args) {

        TreeSet<Learner> learners =
                new TreeSet<>(
                    Comparator.comparingInt(Learner::getScore)
                    .thenComparingInt(Learner::getLearnerId)
                );

        learners.add(new Learner(101, "Rahul", false, 1, "Java", 85));
        learners.add(new Learner(102, "Priya", true, 2, "SQL", 95));
        learners.add(new Learner(103, "Amit", false, 3, "Java", 75));
        learners.add(new Learner(104, "Sneha", true, 4, "SQL", 90));
        learners.add(new Learner(105, "Karan", true, 5, "Java", 80));

        System.out.println("LEARNERS SORTED BY SCORE");
        System.out.println("-------------------------");

        learners.forEach(l -> System.out.println(l));
    }
}
