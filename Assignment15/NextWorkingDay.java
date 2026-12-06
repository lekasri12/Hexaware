package Assignment15;

import java.time.LocalDate;
import java.time.DayOfWeek;
import java.util.HashSet;
import java.util.Set;

public class NextWorkingDay {

    public static void main(String[] args) {

        // Invoice due date
        LocalDate dueDate = LocalDate.of(2026, 12, 25);

        // Store public holidays
        Set<LocalDate> holidays = new HashSet<>();

        holidays.add(LocalDate.of(2026, 12, 25));
        holidays.add(LocalDate.of(2026, 12, 28));

        // Find the next working day
        LocalDate workingDay = dueDate;

        while (workingDay.getDayOfWeek() == DayOfWeek.SATURDAY ||
               workingDay.getDayOfWeek() == DayOfWeek.SUNDAY ||
               holidays.contains(workingDay)) {

            workingDay = workingDay.plusDays(1);
        }

        System.out.println("Original Due Date: " + dueDate);
        System.out.println("Next Working Day: " + workingDay);
    }
}
