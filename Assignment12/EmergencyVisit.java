class EmergencyVisit extends Visit {

    private double treatmentCharges;
    private double surcharge;

    EmergencyVisit(String visitId, Patient patient, Doctor doctor,
                   int month, double treatmentCharges, double surcharge) {

        super(visitId, patient, doctor, month);

        this.treatmentCharges = treatmentCharges;
        this.surcharge = surcharge;
    }

    @Override
    double calculateBill() {
        return treatmentCharges + surcharge;
    }
}
