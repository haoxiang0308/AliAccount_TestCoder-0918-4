import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Date;
import java.util.UUID;

public class SimulateNetworkRequest {
    // 生成随机文件名
    public static String generateRandomFileName() {
        String chars = "abcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder randomName = new StringBuilder();
        for (int i = 0; i < 10; i++) {
            int index = (int) (Math.random() * chars.length());
            randomName.append(chars.charAt(index));
        }
        return randomName.toString() + ".kt";
    }

    // 将数据保存到随机命名的.kt文件
    public static void saveDataToRandomFile(String data) throws IOException {
        String fileName = generateRandomFileName();
        File file = new File(fileName);
        
        try (FileWriter writer = new FileWriter(file)) {
            writer.write("// Generated at " + new Date() + "\n");
            writer.write("// Random network request result\n\n");
            writer.write("object NetworkResult {\n");
            writer.write("    const val RESPONSE_DATA = \"" + data.replace("\"", "\\\"") + "\"\n");
            writer.write("}\n");
        }
        
        System.out.println("Data saved to file: " + fileName);
    }

    public static void main(String[] args) {
        try {
            System.out.println("Simulating network request...");
            // 模拟网络请求返回的数据
            String networkData = "{ \"status\": \"success\", \"message\": \"Hello from network request!\", \"timestamp\": \"" + System.currentTimeMillis() + "\", \"id\": \"" + UUID.randomUUID() + "\" }";
            System.out.println("Network request completed!");
            System.out.println("Response: " + networkData);
            
            System.out.println("\nSaving data to random .kt file...");
            saveDataToRandomFile(networkData);
            System.out.println("Data successfully saved!");
            
            // 显示生成的文件
            System.out.println("\nListing all .kt files in current directory:");
            File currentDir = new File(".");
            File[] files = currentDir.listFiles((dir, name) -> name.endsWith(".kt"));
            if (files != null) {
                for (File file : files) {
                    System.out.println("- " + file.getName());
                }
            }
        } catch (Exception e) {
            System.out.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        }
    }
}