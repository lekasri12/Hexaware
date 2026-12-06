class Appointment {

    private Patient patient;
    private Doctor doctor;

    Appointment(Patient patient, Doctor doctor) {

        this.patient = patient;
        this.doctor = doctor;
    }

    void displayDetails() {

        System.out.println("Hospital Appointment Details");

        System.out.println(
            "Patient Name: " + patient.getPatientName()
        );

        System.out.println(
            "Doctor Name: " + doctor.getDoctorName()
        );

        System.out.println(
            "Department: " + doctor.getDepartment()
        );
    }
}

public class Task5Example {

    public static void main(String[] args) {

        Patient p1 = new Patient(101, "Rahul");

        Doctor d1 = new Doctor(
            201, "Dr. Kumar", "Cardiology"
        );

        Appointment a1 = new Appointment(p1, d1);

        a1.displayDetails();
    }
}
