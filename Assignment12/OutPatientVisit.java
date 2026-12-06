class OutPatientVisit extends Visit {

    private double consultationFee;
    private double medicineCharges;

    OutPatientVisit(String visitId, Patient patient, Doctor doctor,
                int month, double consultationFee,
                double medicineCharges) {

    super(visitId, patient, doctor, month);

    this.consultationFee = consultationFee;
    this.medicineCharges = medicineCharges;
}

    @Override
    double calculateBill() {
        return consultationFee + medicineCharges;
    }
}
