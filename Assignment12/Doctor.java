class Doctor {

    private int doctorId;
    private String doctorName;
    private String department;

    Doctor(int doctorId, String doctorName, String department) {

        this.doctorId = doctorId;
        this.doctorName = doctorName;
        this.department = department;
    }

    public int getDoctorId() {
        return doctorId;
    }

    public String getDoctorName() {
        return doctorName;
    }

    public String getDepartment() {
        return department;
    }
}
