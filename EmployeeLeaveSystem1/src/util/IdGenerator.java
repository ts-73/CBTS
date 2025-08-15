package util;

import java.util.Random;

public class IdGenerator {

    // Generate Employee ID starting with "CBTS" + 4 random digits
    public static String generateEmpId() {
        Random rand = new Random();
        int num = 1000 + rand.nextInt(9000); // random 4-digit number
        return "CBTS" + num;
    }
}
