package Assignment13;

public class AttendanceRecordDemo {

    public static void main(String[] args) {

        AttendanceRecord record = new AttendanceRecord(
                101,
                "Asha",
                "2024-03-01",
                "Present"
        );

        System.out.println("Attendance Record");
        System.out.println("-------------------------");

        System.out.println("Learner ID: " + record.learnerId());
        System.out.println("Learner Name: " + record.learnerName());
        System.out.println("Date: " + record.date());
        System.out.println("Status: " + record.status());

    }
}
