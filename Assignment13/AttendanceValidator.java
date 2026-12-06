
package Assignment13;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;

public class AttendanceValidator {

    public static void main(String[] args) {

        String[] records = {
            "L101|Asha|2024-03-01|P",
            "L102|Rahul|2024-03-01|A",
            "L103|Priya|2024-03-02|P",
            "L104|Amit|2024-03-03",
            "L105||2024-03-03|P",
            "101|Sneha|2024-03-04|P",
            "L106|Kumar|WrongDate|P"
        };

        System.out.println("ATTENDANCE VALIDATION REPORT");
        System.out.println("------------------------------------");

        for (String record : records) {

            String[] data = record.split("\\|", -1);

            if (data.length != 4) {
                System.out.println("Malformed Record: " + record);
                continue;
            }

            String learnerId = data[0].strip();
            String learnerName = data[1].strip();
            String date = data[2].strip();
            String status = data[3].strip();

            boolean valid = true;

            if (!learnerId.matches("L\\d+")) {
                valid = false;
            }

            if (learnerName.isEmpty()) {
                valid = false;
            }

            if (!status.equals("P") && !status.equals("A")) {
                valid = false;
            }

            try {
                LocalDate.parse(date);
            }
            catch (DateTimeParseException e) {
                valid = false;
            }

            if (valid) {
                System.out.println("Valid Record: " + record);
            }
            else {
                System.out.println("Malformed Record: " + record);
            }
        }
    }
}
