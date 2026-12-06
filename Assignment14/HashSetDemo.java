
package Assignment14;

import java.util.ArrayList;
import java.util.HashSet;

public class HashSetDemo {

    public static void main(String[] args) {

        ArrayList<Learner> registrations = new ArrayList<>();

        registrations.add(new Learner(101, "Rahul", false, 1));
        registrations.add(new Learner(102, "Priya", true, 2));
        registrations.add(new Learner(101, "Rahul", false, 3));
        registrations.add(new Learner(103, "Amit", false, 4));
        registrations.add(new Learner(102, "Priya", true, 5));
        registrations.add(new Learner(104, "Sneha", true, 6));

        System.out.println("Total Registrations: "
                + registrations.size());

        HashSet<Learner> uniqueLearners =
                new HashSet<>(registrations);

        System.out.println("\nUnique Registrations:");

        uniqueLearners.forEach(l ->
                System.out.println(l));

        int removed = registrations.size() - uniqueLearners.size();

        System.out.println("\nTotal Unique Learners: "
                + uniqueLearners.size());

        System.out.println("Duplicate Registrations Removed: "
                + removed);
    }
}
