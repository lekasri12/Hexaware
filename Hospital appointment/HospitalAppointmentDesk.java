
import java.util.*;

public class HospitalAppointmentDesk {

    // Patient class
    static class Patient {
        int patientId;
        String name;

        Patient(int id, String name) {
            patientId = id;
            this.name = name;
        }
    }

    // Appointment class
    static class Appointment {
        int patientId, urgency, arrival, start, end;
        String doctor;

        Appointment(int id, String doctor, int urgency,
                    int arrival, int start, int end) {
            patientId = id;
            this.doctor = doctor;
            this.urgency = urgency;
            this.arrival = arrival;
            this.start = start;
            this.end = end;
        }

        public String toString() {
            return patientId + " " + doctor + " Urgency: "
                    + urgency + " Arrival: " + arrival
                    + " Slot: " + start + "-" + end;
        }
    }

    // Custom Queue
    static class MyQueue {
        int a[] = new int[100];
        int front = 0, rear = -1;

        void enqueue(int x) {
            if (rear == 99) {
                System.out.println("Queue Full");
                return;
            }
            a[++rear] = x;
        }

        int dequeue() {
            if (front > rear) return -1;
            return a[front++];
        }

        boolean isEmpty() {
            return front > rear;
        }
    }

    // Custom Stack
    static class MyStack {
        int a[] = new int[100];
        int top = -1;

        void push(int x) {
            if (top == 99) return;
            a[++top] = x;
        }

        int pop() {
            if (top == -1) return -1;
            return a[top--];
        }

        boolean isEmpty() {
            return top == -1;
        }
    }

    // Compare urgency and arrival time
    static int compare(Appointment a, Appointment b) {
        if (a.urgency != b.urgency)
            return a.urgency - b.urgency;

        return a.arrival - b.arrival;
    }

    // TASK 1: Linear Search
    static int linearSearch(Patient a[], int id) {
        for (int i = 0; i < a.length; i++) {
            if (a[i].patientId == id)
                return i;
        }
        return -1;
    }

    // TASK 1: Binary Search
    static int binarySearch(Patient a[], int id) {
        int low = 0, high = a.length - 1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (a[mid].patientId == id)
                return mid;
            else if (id < a[mid].patientId)
                high = mid - 1;
            else
                low = mid + 1;
        }
        return -1;
    }

    static void task1() {

        Patient patients[] = new Patient[20000];

        for (int i = 0; i < 20000; i++) {
            patients[i] = new Patient(i + 1, "Patient" + (i + 1));
        }

        int target = 20000;
        long start, linearTime, binaryTime;
        int found = -1;

        start = System.nanoTime();

        for (int i = 0; i < 1000; i++)
            found = linearSearch(patients, target);

        linearTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int i = 0; i < 1000; i++)
            found = binarySearch(patients, target);

        binaryTime = System.nanoTime() - start;

        System.out.println("\nTASK 1: PATIENT SEARCH");
        System.out.println("Total Patients: 20000");
        System.out.println("Patient Found: " + patients[found].name);
        System.out.println("Linear Search Time: " + linearTime + " ns");
        System.out.println("Binary Search Time: " + binaryTime + " ns");
    }

    // TASK 2: Selection Sort
    static int selectionSort(Appointment a[]) {
        int swaps = 0;

        for (int i = 0; i < a.length - 1; i++) {
            int min = i;

            for (int j = i + 1; j < a.length; j++) {
                if (compare(a[j], a[min]) < 0)
                    min = j;
            }

            if (min != i) {
                Appointment temp = a[i];
                a[i] = a[min];
                a[min] = temp;
                swaps++;
            }
        }
        return swaps;
    }

    // TASK 2: Quick Sort
    static int quickSwaps = 0;

    static void quickSort(Appointment a[], int low, int high) {
        if (low < high) {
            int p = partition(a, low, high);
            quickSort(a, low, p - 1);
            quickSort(a, p + 1, high);
        }
    }

    static int partition(Appointment a[], int low, int high) {
        Appointment pivot = a[high];
        int i = low - 1;

        for (int j = low; j < high; j++) {
            if (compare(a[j], pivot) <= 0) {
                i++;
                if (i != j) {
                    Appointment temp = a[i];
                    a[i] = a[j];
                    a[j] = temp;
                    quickSwaps++;
                }
            }
        }

        if (i + 1 != high) {
            Appointment temp = a[i + 1];
            a[i + 1] = a[high];
            a[high] = temp;
            quickSwaps++;
        }

        return i + 1;
    }

    static void task2() {

        Appointment original[] = {
            new Appointment(101, "Dr.A", 3, 30, 9, 10),
            new Appointment(102, "Dr.B", 1, 20, 10, 11),
            new Appointment(103, "Dr.C", 2, 10, 11, 12),
            new Appointment(104, "Dr.A", 1, 15, 12, 13),
            new Appointment(105, "Dr.B", 3, 25, 13, 14)
        };

        Appointment a[] = original.clone();
        Appointment b[] = original.clone();

        long start = System.nanoTime();
        int selectionSwaps = selectionSort(a);
        long selectionTime = System.nanoTime() - start;

        quickSwaps = 0;
        start = System.nanoTime();
        quickSort(b, 0, b.length - 1);
        long quickTime = System.nanoTime() - start;

        System.out.println("\nTASK 2: APPOINTMENT SORTING");

        System.out.println("Selection Sort:");
        for (Appointment x : a)
            System.out.println(x);

        System.out.println("Swaps: " + selectionSwaps);
        System.out.println("Time: " + selectionTime + " ns");

        System.out.println("\nQuick Sort:");
        for (Appointment x : b)
            System.out.println(x);

        System.out.println("Swaps: " + quickSwaps);
        System.out.println("Time: " + quickTime + " ns");
    }

    // TASK 3: Double Booking
    static void task3() {

        HashSet<String> booked = new HashSet<>();

        int patientId = 101;
        int slot = 9;

        String key = patientId + "-" + slot;

        System.out.println("\nTASK 3: DOUBLE BOOKING");

        if (booked.add(key))
            System.out.println("Booking Successful");
        else
            System.out.println("Double Booking");

        if (booked.add(key))
            System.out.println("Booking Successful");
        else
            System.out.println("Double Booking Detected");
    }

    // TASK 4: Queue and Stack
    static void task4() {

        MyQueue q = new MyQueue();
        MyStack st = new MyStack();

        System.out.println("\nTASK 4: WALK-IN QUEUE");

        q.enqueue(101);
        q.enqueue(102);
        q.enqueue(103);

        while (!q.isEmpty())
            System.out.println("Patient: " + q.dequeue());

        System.out.println("\nRECENT PATIENT HISTORY");

        st.push(101);
        st.push(102);
        st.push(103);

        while (!st.isEmpty())
            System.out.println("Viewed: " + st.pop());
    }

    // TASK 5: Find previous compatible appointment
    static int previous(Appointment a[], int i) {
        int low = 0, high = i - 1, ans = -1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (a[mid].end <= a[i].start) {
                ans = mid;
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }
        return ans;
    }

    // TASK 5: Dynamic Programming
    static void task5() {

        Appointment a[] = {
            new Appointment(101, "Dr.A", 1, 1, 9, 10),
            new Appointment(102, "Dr.A", 1, 2, 9, 11),
            new Appointment(103, "Dr.A", 1, 3, 10, 12),
            new Appointment(104, "Dr.A", 1, 4, 11, 12),
            new Appointment(105, "Dr.A", 1, 5, 12, 14)
        };

        Arrays.sort(a, Comparator.comparingInt(x -> x.end));

        int n = a.length;
        int dp[] = new int[n];

        dp[0] = 1;

        for (int i = 1; i < n; i++) {

            int p = previous(a, i);

            int include = 1;
            if (p != -1)
                include = 1 + dp[p];

            int exclude = dp[i - 1];

            dp[i] = Math.max(include, exclude);
        }

        // Greedy approach
        int greedyCount = 0;
        int lastEnd = -1;

        for (int i = 0; i < n; i++) {
            if (a[i].start >= lastEnd) {
                greedyCount++;
                lastEnd = a[i].end;
            }
        }

        System.out.println("\nTASK 5: DYNAMIC PROGRAMMING");
        System.out.println("Maximum Appointments using DP: " + dp[n - 1]);
        System.out.println("Appointments using Greedy: " + greedyCount);
    }

    // MAIN METHOD
    public static void main(String[] args) {

        System.out.println("===== HOSPITAL APPOINTMENT DESK =====");

        task1();
        task2();
        task3();
        task4();
        task5();

        System.out.println("\nPROGRAM COMPLETED SUCCESSFULLY!");
    }
}
