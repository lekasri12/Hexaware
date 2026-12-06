class Patient {

    private int patientId;
    private String patientName;

    Patient(int patientId, String patientName) {

        this.patientId = patientId;
        this.patientName = patientName;
    }

    public int getPatientId() {
        return patientId;
    }

    public String getPatientName() {
        return patientName;
    }
}
