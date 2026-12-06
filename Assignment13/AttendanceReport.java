package Assignment13;

public class AttendanceReport {

    public static void main(String[] args) {

        String courseCode = "JAVA-2026";

        // Using substring()
        String courseName = courseCode.substring(0, 4);

        String[] learnerNames = {
            " Rahul ",
            " Priya ",
            " Amit ",
            " Sneha "
        };

        int[] totalClasses = {30, 30, 30, 30};
        int[] attendedClasses = {28, 25, 20, 29};

        // Using repeat()
        System.out.println("=".repeat(75));

        System.out.println("          " + courseName + " ATTENDANCE REPORT");

        System.out.println("=".repeat(75));

        // Using join()
        String header = String.join(" | ",
                String.format("%-10s", "ID"),
                String.format("%-15s", "LEARNER"),
                String.format("%-10s", "TOTAL"),
                String.format("%-10s", "ATTENDED"),
                String.format("%-12s", "PERCENTAGE"));

        System.out.println(header);

        System.out.println("-".repeat(75));

        for (int i = 0; i < learnerNames.length; i++) {

            // Using strip()
            String name = learnerNames[i].strip();

            double percentage =
                    (attendedClasses[i] * 100.0) / totalClasses[i];

            // Using format()
            String row = String.format(
                    "%-10d | %-15s | %-10d | %-10d | %.2f%%",
                    i + 101,
                    name,
                    totalClasses[i],
                    attendedClasses[i],
                    percentage
            );

            System.out.println(row);
        }

        System.out.println("=".repeat(75));
    }
}

