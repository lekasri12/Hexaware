package Assignment16;

import java.util.ArrayList;
import java.util.List;

public class PerformanceComparison {

    public static void main(String[] args) {

        // Generate 100,000 server log records
        List<String> logs = new ArrayList<>();

        for (int i = 1; i <= 100000; i++) {

            String level;

            if (i % 5 == 0) {
                level = "ERROR";
            } else {
                level = "INFO";
            }

            String log = "2026-12-06T10:15:30|AuthService|"
                    + level + "|250|Server log " + i;

            logs.add(log);
        }

        System.out.println("Total Log Records: " + logs.size());

        // 1. Traditional FOR LOOP
        long start1 = System.nanoTime();

        int loopCount = 0;

        for (String log : logs) {

            String[] data = log.split("\\|");

            if (data[2].equals("ERROR")) {
                loopCount++;
            }
        }

        long end1 = System.nanoTime();

        // 2. Sequential STREAM
        long start2 = System.nanoTime();

        long streamCount = logs.stream()
                .map(log -> log.split("\\|"))
                .filter(data -> data[2].equals("ERROR"))
                .count();

        long end2 = System.nanoTime();

        // 3. PARALLEL STREAM
        long start3 = System.nanoTime();

        long parallelCount = logs.parallelStream()
                .map(log -> log.split("\\|"))
                .filter(data -> data[2].equals("ERROR"))
                .count();

        long end3 = System.nanoTime();

        // Display results
        System.out.println("\nFOR LOOP:");
        System.out.println("Error Count: " + loopCount);
        System.out.println("Time: " + (end1 - start1) + " ns");

        System.out.println("\nSEQUENTIAL STREAM:");
        System.out.println("Error Count: " + streamCount);
        System.out.println("Time: " + (end2 - start2) + " ns");

        System.out.println("\nPARALLEL STREAM:");
        System.out.println("Error Count: " + parallelCount);
        System.out.println("Time: " + (end3 - start3) + " ns");

    }
}
