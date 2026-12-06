package Assignment15;

import java.time.ZonedDateTime;
import java.time.ZoneId;
import java.time.Instant;

public class TimeZoned {

    public static void main(String[] args) {

        // Current date and time in UTC
        ZonedDateTime utcTime = ZonedDateTime.now(ZoneId.of("UTC"));

        // Convert UTC time into Indian time
        ZonedDateTime indiaTime =
                utcTime.withZoneSameInstant(ZoneId.of("Asia/Kolkata"));

        // Convert UTC time into New York time
        ZonedDateTime newYorkTime =
                utcTime.withZoneSameInstant(ZoneId.of("America/New_York"));

        // Convert ZonedDateTime into Instant
        Instant invoiceInstant = utcTime.toInstant();

        System.out.println("UTC Time: " + utcTime);
        System.out.println("India Time: " + indiaTime);
        System.out.println("New York Time: " + newYorkTime);

        System.out.println("\nInvoice Instant: " + invoiceInstant);
    }
}
