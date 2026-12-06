
package Assignment16;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDateTime;
import java.util.Optional;
import java.util.stream.Stream;

public class Main {

    public static Optional<LogEntry> parseLine(String line) {

        try {

            String[] data = line.split("\\|", 5);

            if (data.length != 5) {
                throw new IllegalArgumentException("Invalid log format");
            }

            LocalDateTime timestamp =
                    LocalDateTime.parse(data[0]);

            String service = data[1];
            String level = data[2];

            long responseTime = Long.parseLong(data[3]);

            if (responseTime < 0) {
                throw new IllegalArgumentException("Negative response time");
            }

            String message = data[4];

            return Optional.of(
                    new LogEntry(timestamp, service, level,
                                 responseTime, message)
            );

        } catch (RuntimeException e) {

            System.out.println("Malformed Log: " + line);

            return Optional.empty();
        }
    }

    public static void main(String[] args) {

        Path path = Path.of("Assignment16", "server.log");

        try (Stream<String> lines = Files.lines(path)) {

            lines.map(line -> parseLine(line))
                 .flatMap(Optional::stream)
                 .forEach(entry ->
                         System.out.println(entry)
                 );

        } catch (IOException e) {

            System.out.println("Error reading log file!");
            e.printStackTrace();
        }
    }
}
