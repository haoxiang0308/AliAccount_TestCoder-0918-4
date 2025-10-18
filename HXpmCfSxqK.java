import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HXpmCfSxqK {
    
    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST controller!";
    }
    
    @GetMapping("/greeting")
    public String greeting() {
        return "Welcome to our Spring Boot application!";
    }
}