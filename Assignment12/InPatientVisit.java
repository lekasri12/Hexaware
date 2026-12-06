class InPatientVisit extends Visit {

    private int numberOfDays;
    private double perDayCharge;

    InPatientVisit(String visitId, Patient patient, Doctor doctor,
               int month, int numberOfDays, double perDayCharge) {

    super(visitId, patient, doctor, month);

    this.numberOfDays = numberOfDays;
    this.perDayCharge = perDayCharge;
}

    @Override
    double calculateBill() {
        return numberOfDays * perDayCharge;
    }
}
