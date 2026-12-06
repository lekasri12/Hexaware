
package Assignment16;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeMap;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class LogGrouping {

    public static void main(String[] args) {

        Path path = Path.of("Assignment16", "server.log");

        try (Stream<String> lines = Files.lines(path)) {

            // Read and store all valid log entries
            List<LogEntry> entries = lines
                    .map(line -> Main.parseLine(line))
                    .flatMap(Optional::stream)
                    .collect(Collectors.toList());

            // Count errors per hour
            Map<Integer, Long> errorsPerHour =
                    entries.stream()
                    .filter(entry -> entry.level().equals("ERROR"))
                    .collect(Collectors.groupingBy(
                            entry -> entry.timestamp().getHour(),
                            TreeMap::new,
                            Collectors.counting()
                    ));

            System.out.println("Errors Per Hour:");

            errorsPerHour.forEach((hour, count) ->
                    System.out.println(hour + ":00 = " + count)
            );

            // Calculate average response time per service
            Map<String, Double> averageResponse =
                    entries.stream()
                    .collect(Collectors.groupingBy(
                            LogEntry::service,
                            Collectors.averagingDouble(
                                    LogEntry::responseTime
                            )
                    ));

            System.out.println("\nAverage Response Time Per Service:");

            averageResponse.forEach((service, average) ->
                    System.out.printf(
                            "%s = %.2f ms%n", service, average
                    )
            );

        } catch (IOException e) {

            System.out.println("Error reading log file!");
            e.printStackTrace();
        }
    }
}
