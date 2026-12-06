
package Assignment16;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Optional;
import java.util.stream.Stream;

public class ErrorReport {

    public static void main(String[] args) {

        Path path = Path.of("Assignment16", "server.log");

        try (Stream<String> lines = Files.lines(path)) {

            lines.map(line -> Main.parseLine(line))
                 .flatMap(Optional::stream)
                 .filter(entry -> entry.level().equals("ERROR"))
                 .map(entry -> entry.message())
                 .distinct()
                 .sorted()
                 .limit(10)
                 .forEach(message ->
                         System.out.println(message)
                 );

        } catch (IOException e) {

            System.out.println("Error reading log file!");
            e.printStackTrace();
        }
    }
}
