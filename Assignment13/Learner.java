package Assignment13;
import java.util.Objects;

public class Learner {

    private int learnerId;
    private String learnerName;

    public Learner(int learnerId, String learnerName) {
        this.learnerId = learnerId;
        this.learnerName = learnerName;
    }

    public int getLearnerId() {
        return learnerId;
    }

    public String getLearnerName() {
        return learnerName;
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
    public String toString() {
        return learnerId + " - " + learnerName;
    }
}

