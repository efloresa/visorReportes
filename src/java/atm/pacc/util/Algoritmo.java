
package atm.pacc.util;

import java.io.UnsupportedEncodingException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;
import org.apache.commons.codec.binary.Base64;

public class Algoritmo {

    private static String strkey = "Blowfish";
    private static Base64 base64 = new Base64(true);
    
    //decrypt using blow fish algorithm
    public static String decrypt(String encrypted){
        try {
            byte[] encryptedData = base64.decodeBase64(encrypted);
            SecretKeySpec key = new SecretKeySpec(strkey.getBytes("UTF8"), "Blowfish");
            Cipher cipher = Cipher.getInstance("Blowfish");
            cipher.init(Cipher.DECRYPT_MODE, key);
            byte[] decrypted = cipher.doFinal(encryptedData);
            return new String(decrypted);
        } catch (Exception ex) {
            Logger.getLogger(Algoritmo.class.getName()).log(Level.SEVERE, null, ex);
        }
        return "";

    }
    
    public static String decryptUsuario(String strEncrypted){
        String result = decrypt(strEncrypted);
        result = result.substring(0, result.indexOf(";", 1));
        return result;
    }
    
    public static String decryptIP(String strEncrypted){
        String result = decrypt(strEncrypted);
        result = result.substring(result.indexOf(";", 1)+1, result.lastIndexOf(";"));
        return result;
    }
    
    public static String decryptHost(String strEncrypted){
        String result = decrypt(strEncrypted);
        result = result.substring(result.lastIndexOf(";")+1, result.length()-1);
        return result;
    }
    
    public static void main(String args[]){
        String ii= "oHJ1IMSVIgEWzP694xGobIA_VVPaIhPWzX812hMh2sM";
        String txt = decrypt(ii);
        System.out.println(txt);
        System.out.println(decryptUsuario(ii));
        System.out.println(decryptIP(ii));
        System.out.println(decryptHost(ii));
    }
}
