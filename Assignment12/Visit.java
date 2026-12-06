abstract class Visit {

    private final String visitId;

    private Patient patient;
    private Doctor doctor;
    private int month;
    private VisitType visitType;

    Visit(String visitId, Patient patient, Doctor doctor, int month) {

        this.visitId = visitId;
        this.patient = patient;
        this.doctor = doctor;
        this.month = month;
    }

    public String getVisitId() {
        return visitId;
    }

    public Patient getPatient() {
        return patient;
    }

    public Doctor getDoctor() {
        return doctor;
    }

    public int getMonth() {
        return month;
    }

    public VisitType getVisitType() {
    return visitType;
}

    abstract double calculateBill();

    double calculateBill(double discount) {

        double bill = calculateBill();

        return bill - (bill * discount / 100);
    }
}
