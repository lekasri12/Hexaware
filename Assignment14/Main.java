package Assignment14;

import java.util.PriorityQueue;
import java.util.Comparator;
import java.util.Objects;

public class Main {

    public static void main(String[] args) {

        PriorityQueue<Learner> waitlist =
                new PriorityQueue<>(
                    Comparator.comparing(Learner::isSenior)
                    .reversed()
                    .thenComparingInt(Learner::getRegistrationOrder)
                );

        waitlist.add(new Learner(101, "Rahul", false, 1));
        waitlist.add(new Learner(102, "Priya", true, 2));
        waitlist.add(new Learner(103, "Amit", false, 3));
        waitlist.add(new Learner(104, "Sneha", true, 4));
        waitlist.add(new Learner(105, "Karan", true, 1));

        System.out.println("COURSE WAITLIST");
        System.out.println("____________________________________________");

        while (!waitlist.isEmpty()) {

            System.out.println(waitlist.poll());

        }
    }
}
