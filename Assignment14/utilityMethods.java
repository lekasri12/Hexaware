
package Assignment14;

import java.util.Arrays;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class utilityMethods {

    public static void main(String[] args) {

        // 1. ARRAYS SORT

        int[] scores = {85, 65, 95, 75, 90};

        Arrays.sort(scores);

        System.out.println("Sorted Scores:");
        System.out.println(Arrays.toString(scores));


        // 2. ARRAYS BINARY SEARCH

        int searchScore = 85;

        int position = Arrays.binarySearch(scores, searchScore);

        System.out.println("\nSearching Score: " + searchScore);
        System.out.println("Position: " + position);


        // 3. COLLECTIONS REVERSE

        ArrayList<String> learners = new ArrayList<>();

        learners.add("Rahul");
        learners.add("Priya");
        learners.add("Amit");
        learners.add("Sneha");
        learners.add("Karan");

        Collections.reverse(learners);

        System.out.println("\nReversed Learner List:");
        System.out.println(learners);


        // 4. COLLECTIONS UNMODIFIABLELIST

        List<String> finalRoster =
                Collections.unmodifiableList(learners);

        System.out.println("\nFinal Roster:");
        System.out.println(finalRoster);

        System.out.println("\nTrying to modify the final roster:");

        try {
            finalRoster.add("Arun");
        }
        catch (UnsupportedOperationException e) {
            System.out.println("Modification is not allowed!");
        }
    }
}
