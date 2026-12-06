package Assignment14;

import java.util.Objects;

public class Learner implements Comparable<Learner> {

    private int learnerId;
    private String learnerName;
    private boolean senior;
    private int registrationOrder;
    private String courseName;
    private int score;

    public Learner(int learnerId, String learnerName,
               boolean senior, int registrationOrder) {

    this(learnerId, learnerName, senior,
         registrationOrder, "Not Assigned", 0);
}

    public Learner(int learnerId, String learnerName,
               boolean senior, int registrationOrder,
               String courseName, int score) {

    this.learnerId = learnerId;
    this.learnerName = learnerName;
    this.senior = senior;
    this.registrationOrder = registrationOrder;
    this.courseName = courseName;
    this.score = score;
}

    public int getLearnerId() {
        return learnerId;
    }

    public String getLearnerName() {
        return learnerName;
    }

    public boolean isSenior() {
        return senior;
    }

    public int getRegistrationOrder() {
        return registrationOrder;
    }
    public String getCourseName() {
    return courseName;
    }

    public int getScore() {
        return score;
    }

    @Override
public String toString() {
    return learnerId + " - " + learnerName
            + " - " + courseName
            + " - Score: " + score;
}
    
@Override
public boolean equals(Object obj) {

    if (this == obj)
        return true;

    if (obj == null || getClass() != obj.getClass())
        return false;

    Learner learner = (Learner) obj;

    return learnerId == learner.learnerId;
}

@Override
public int hashCode() {
    return Objects.hash(learnerId);
}
@Override
public int compareTo(Learner l) {
    return Integer.compare(this.learnerId, l.learnerId);
}

}
