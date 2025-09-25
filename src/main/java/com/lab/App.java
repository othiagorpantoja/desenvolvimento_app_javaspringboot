import org.springframework.boot.*;
import org.springframework.boot.autoconfigure.*;
import org.springframework.web.bind.annotation.*;

@SpringBootApplication
@RestController
public class App {
    @GetMapping("/")
    String home() {
        return "Hello AKS from Java!";
    }

    public static void main(String[] args) {
        SpringApplication.run(App.class, args);
    }
}
