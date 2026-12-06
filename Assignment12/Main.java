public class Main {

    public static void main(String[] args) {

        // Creating Patient objects

        Patient p1 = new Patient(101, "Rahul");
        Patient p2 = new Patient(102, "Priya");
        Patient p3 = new Patient(103, "Arun");

        // Creating Doctor objects

        Doctor d1 = new Doctor(201, "Dr. Kumar", "Cardiology");
        Doctor d2 = new Doctor(202, "Dr. Meena", "Neurology");
        Doctor d3 = new Doctor(203, "Dr. Ravi", "Emergency");

        // Creating Visit array

        Visit[] visits = new Visit[3];

        visits[0] = new OutPatientVisit(
            "V101", p1, d1, 1, 500, 300
        );

        visits[1] = new InPatientVisit(
            "V102", p2, d2, 1, 3, 2000
        );

        visits[2] = new EmergencyVisit(
            "V103", p3, d3, 2, 3000, 1000
        );

        // Creating 2D array

        String[] departments = {
            "Cardiology", "Neurology", "Emergency"
        };

        double[][] monthlyTotals = new double[3][12];

        // Polymorphic loop

        System.out.println("HOSPITAL BILL SUMMARY");

        for (int i = 0; i < visits.length; i++) {

            Visit v = visits[i];

            double bill = v.calculateBill();

            System.out.println("\nVisit ID: " + v.getVisitId());

            System.out.println(
                "Patient: " + v.getPatient().getPatientName()
            );

            System.out.println(
                "Doctor: " + v.getDoctor().getDoctorName()
            );

            System.out.println(
                "Department: " + v.getDoctor().getDepartment()
            );

            System.out.println(
                "Visit Type: " + v.getVisitType()
            );

            System.out.println("Bill: Rs." + bill);

            // Adding department-wise monthly total

            for (int j = 0; j < departments.length; j++) {

                if (departments[j].equals(
                    v.getDoctor().getDepartment())) {

                    monthlyTotals[j][v.getMonth() - 1] += bill;
                }
            }
        }

        // Display monthly totals

        System.out.println("\nMONTHLY DEPARTMENT TOTALS");

        for (int i = 0; i < departments.length; i++) {

            System.out.println("\nDepartment: " + departments[i]);

            for (int j = 0; j < 12; j++) {

                if (monthlyTotals[i][j] > 0) {

                    System.out.println(
                        "Month " + (j + 1) +
                        " Total: Rs." + monthlyTotals[i][j]
                    );
                }
            }
        }

        // Method overloading demonstration

        System.out.println("\nDISCOUNTED BILL");

        System.out.println(
            "Bill after 10% discount: Rs."
            + visits[0].calculateBill(10)
        );
    }
}
