
package Assignment16;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class LogSummary {

    public static void main(String[] args) {

        Path path = Path.of("Assignment16", "server.log");

        try (Stream<String> lines = Files.lines(path)) {

            // Read all valid log entries
            List<LogEntry> entries = lines
                    .map(line -> Main.parseLine(line))
                    .flatMap(Optional::stream)
                    .collect(Collectors.toList());

            // Find maximum response time using reduce()
            long maxUsingReduce = entries.stream()
                    .map(LogEntry::responseTime)
                    .reduce(Long::max)
                    .orElse(0L);

            System.out.println(
                    "Maximum Response Time using reduce(): "
                    + maxUsingReduce + " ms"
            );

            // Find maximum response time using max()
            long maxUsingMax = entries.stream()
                    .map(LogEntry::responseTime)
                    .max(Long::compareTo)
                    .orElse(0L);

            System.out.println(
                    "Maximum Response Time using max(): "
                    + maxUsingMax + " ms"
            );

            // Get distinct service names
            String serviceList = entries.stream()
                    .map(LogEntry::service)
                    .distinct()
                    .sorted()
                    .collect(Collectors.joining(", "));

            System.out.println("\nService List:");
            System.out.println(serviceList);

        } catch (IOException e) {

            System.out.println("Error reading log file!");
            e.printStackTrace();
        }
    }
}
