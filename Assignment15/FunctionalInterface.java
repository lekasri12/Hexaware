
package Assignment15;

import java.util.ArrayList;
//import java.util.Comparator;
import java.util.List;
import java.util.function.Supplier;
import java.util.function.Consumer;
import java.util.function.BiPredicate;

public class FunctionalInterface {

    public static void main(String[] args) {

        // Supplier: Supplies invoice details
        Supplier<String> supplier = () ->
                "Invoice ID: INV101";

        System.out.println(supplier.get());

        // Consumer: Displays invoice information
        Consumer<String> consumer = (details) ->
                System.out.println("Invoice Details: " + details);

        consumer.accept("Payment Pending");

        // BiPredicate: Checks whether invoice is overdue
        BiPredicate<Integer, Integer> isOverdue =
                (dueDays, todayDays) -> todayDays > dueDays;

        System.out.println("\nIs Invoice Overdue?");
        System.out.println(isOverdue.test(10, 20));

        // Store invoice overdue days
        List<Integer> overdueInvoices = new ArrayList<>();

        overdueInvoices.add(15);
        overdueInvoices.add(5);
        overdueInvoices.add(30);
        overdueInvoices.add(10);
        overdueInvoices.add(2);

        // Sort invoices based on overdue days
        overdueInvoices.sort(
                (a, b) -> Integer.compare(b, a)
        );

        System.out.println("\nInvoices Sorted by Overdue Days:");

        overdueInvoices.forEach(
                (days) -> System.out.println(days + " days overdue")
        );
    }
}
