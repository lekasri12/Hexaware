
package Assignment13;

public class StringComparisonDemo {

    public static void main(String[] args) throws InterruptedException {

        // STRING
        String s = "Attendance";
        s.concat(" Report");

        System.out.println("String: " + s);

        // STRINGBUILDER
        StringBuilder sb = new StringBuilder("Attendance");
        sb.append(" Report");

        System.out.println("StringBuilder: " + sb);

        // STRINGBUFFER
        StringBuffer sf = new StringBuffer("Attendance");
        sf.append(" Report");

        System.out.println("StringBuffer: " + sf);

        // THREAD SAFETY EXAMPLE

        StringBuffer buffer = new StringBuffer();

        Thread t1 = new Thread(() -> {
            for (int i = 0; i < 1000; i++) {
                buffer.append("A");
            }
        });

        Thread t2 = new Thread(() -> {
            for (int i = 0; i < 1000; i++) {
                buffer.append("B");
            }
        });

        t1.start();
        t2.start();

        t1.join();
        t2.join();

        System.out.println("Total characters: " + buffer.length());
    }
}
