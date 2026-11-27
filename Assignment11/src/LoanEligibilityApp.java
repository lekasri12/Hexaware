package src;

import java.util.Scanner;

public class LoanEligibilityApp {

    public static void main(String[] args) {

        var sc = new Scanner(System.in);

        int approvalCount = 0;
        int dailyApprovalLimit = 3;

        System.out.println("Loan Eligibility");

        for (int i = 1; i <= 10; i++) {

            // Stop when daily approval limit is reached
            if (approvalCount >= dailyApprovalLimit) {
                System.out.println("\nDaily approval limit reached.");
                break;
            }

            System.out.println("\nApplicant " + i);

            System.out.print("Enter applicant name: ");
            String name = sc.next();

            System.out.print("Enter age: ");
            int age = sc.nextInt();

            System.out.print("Enter monthly income: ");
            double income = sc.nextDouble();

            System.out.print("Enter monthly EMI: ");
            double emi = sc.nextDouble();

            System.out.print("Enter credit score (300-900): ");
            int creditScore = sc.nextInt();

            System.out.print("Enter employment type (Salaried/Self-employed): ");
            String employment = sc.next();

            System.out.print("Enter existing loan amount: ");
            double existingLoan = sc.nextDouble();

            // Edge case validation
            if (age < 0 || income <= 0 || emi < 0 ||
                    creditScore < 300 || creditScore > 900 ||
                    existingLoan < 0) {

                System.out.println("Invalid applicant record. Skipping.");
                continue;
            }

            // Rule 1 - Age
            boolean ageEligible = age >= 21 && age <= 60;

            // Rule 2 - Income-to-EMI ratio
            double emiRatio = (emi / income) * 100;
            boolean emiEligible = emiRatio <= 40;

            // Rule 3 - Credit score
            boolean creditEligible = creditScore >= 650;

            // Rule 4 - Employment
            boolean employmentEligible =
                    employment.equalsIgnoreCase("Salaried") ||
                    employment.equalsIgnoreCase("Self-employed");

            // Rule 5 - Existing loan
            boolean existingLoanEligible = existingLoan <= 500000;

            // Rule 6 - Final decision using nested condition
            boolean eligible = false;

            if (ageEligible) {
                if (emiEligible && creditEligible &&
                        employmentEligible && existingLoanEligible) {
                    eligible = true;
                }
            }

            // Task 3 - Enhanced switch expression
            Integer scoreValue = creditScore;

            String creditBand = switch (scoreValue) {
                case Integer score when score >= 750 -> "Excellent";
                case Integer score when score >= 700 -> "Good";
                case Integer score when score >= 650 -> "Fair";
                default -> "Poor";
            };

            double interestRate = switch (scoreValue) {
                case Integer score when score >= 750 -> 8.0;
                case Integer score when score >= 700 -> 10.0;
                case Integer score when score >= 650 -> 12.0;
                default -> 15.0;
            };

            String loanProduct = switch (scoreValue) {
                case Integer score when score >= 750 -> "Premium Loan";
                case Integer score when score >= 700 -> "Standard Loan";
                case Integer score when score >= 650 -> "Basic Loan";
                default -> "Not Available";
            };

            // Task 5 - Decision table
            System.out.println("\nDECISION TABLE");

            System.out.printf("%-25s %-15s%n", "RULE", "RESULT");
            System.out.printf("%-25s %-15s%n", "Age", ageEligible ? "PASS" : "FAIL");
            System.out.printf("%-25s %-15s%n", "Income-to-EMI Ratio", emiEligible ? "PASS" : "FAIL");
            System.out.printf("%-25s %-15s%n", "Credit Score", creditEligible ? "PASS" : "FAIL");
            System.out.printf("%-25s %-15s%n", "Employment", employmentEligible ? "PASS" : "FAIL");
            System.out.printf("%-25s %-15s%n", "Existing Loan", existingLoanEligible ? "PASS" : "FAIL");

            System.out.printf("%-25s %.2f%%%n", "EMI Ratio", emiRatio);
            System.out.printf("%-25s %s%n", "Credit Band", creditBand);
            System.out.printf("%-25s %.2f%%%n", "Interest Rate", interestRate);
            System.out.printf("%-25s %s%n", "Loan Product", loanProduct);

            // Final decision
            if (eligible) {
                System.out.println("\nFINAL DECISION: APPROVED");
                approvalCount++;
            } else {
                System.out.println("\nFINAL DECISION: REJECTED");
            }

            System.out.println("Approvals so far: " + approvalCount);
        }

        System.out.println("\nTotal approvals today: " + approvalCount);

        sc.close();
    }
}