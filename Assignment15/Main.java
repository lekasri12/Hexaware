package Assignment15;

import java.time.LocalDate;
import java.time.Period;
import java.time.temporal.ChronoUnit;

public class Main {

    public static void main(String[] args) {

        // Invoice date
        LocalDate invoiceDate = LocalDate.of(2026, 10, 1);

        // Add 30 days to invoice date
        Period paymentPeriod = Period.ofDays(30);

        LocalDate dueDate = invoiceDate.plus(paymentPeriod);

        // Today's date
        LocalDate today = LocalDate.now();

        // Calculate overdue days
        long overdueDays = ChronoUnit.DAYS.between(dueDate, today);

        if (overdueDays < 0) {
            overdueDays = 0;
        }

        System.out.println("Invoice Date: " + invoiceDate);
        System.out.println("Due Date: " + dueDate);
        System.out.println("Today's Date: " + today);
        System.out.println("Overdue Days: " + overdueDays);
    }
}
