package miage.utils;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public class Hash {

    public static byte[] generateSalt() {
        SecureRandom random = new SecureRandom();
        byte[] salt = new byte[16];
        random.nextBytes(salt);
        return salt;
    }

    public static String sha256(String input) {
		try {
	        MessageDigest digest = MessageDigest.getInstance("SHA-256");
	        byte[] hash;
			hash = digest.digest(input.getBytes("UTF-8"));
	        return Base64.getEncoder().encodeToString(hash);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
    }

    public static String hash(String input) {
        String hash = sha256(input);
		return hash;
    }
}