import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.http.ResponseEntity;
import org.springframework.http.HttpStatus;

@RestController
public class SpringController_8927 {

    @GetMapping("/hello")
    public ResponseEntity<String> getHello() {
        return new ResponseEntity<>("Hello from Spring Boot REST Controller!", HttpStatus.OK);
    }
    
    @RequestMapping(value = "/greeting", method = RequestMethod.GET)
    public String getGreeting() {
        return "Welcome to Spring Boot!";
    }
}