
package Assignment15;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;

public class DateFormatter {

    public static void main(String[] args) {

        // Create a date
        LocalDate invoiceDate = LocalDate.of(2026, 12, 6);

        // First date format
        DateTimeFormatter format1 =
                DateTimeFormatter.ofPattern("dd-MM-yyyy");

        // Second date format
        DateTimeFormatter format2 =
                DateTimeFormatter.ofPattern("dd MMMM yyyy");

        // Format the date
        String date1 = invoiceDate.format(format1);
        String date2 = invoiceDate.format(format2);

        System.out.println("Format 1: " + date1);
        System.out.println("Format 2: " + date2);

        // Convert String into LocalDate
        String inputDate = "25-12-2026";

        try {
            LocalDate parsedDate =
                    LocalDate.parse(inputDate, format1);

            System.out.println("Parsed Date: " + parsedDate);

        } catch (DateTimeParseException e) {
            System.out.println("Invalid date format!");
        }

        // Handling invalid input
        String wrongDate = "25/12/2026";

        try {
            LocalDate parsedDate =
                    LocalDate.parse(wrongDate, format1);

            System.out.println("Parsed Date: " + parsedDate);

        } catch (DateTimeParseException e) {
            System.out.println("Invalid date: " + wrongDate);
        }
    }
}
