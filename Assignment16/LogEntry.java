
package Assignment16;

import java.time.LocalDateTime;

public record LogEntry(
        LocalDateTime timestamp,
        String service,
        String level,
        long responseTime,
        String message
) {
}
