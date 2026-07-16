package {{BASE_PACKAGE}};

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class {{MAIN_CLASS}} {

    public static void main(String[] args) {
        SpringApplication.run({{MAIN_CLASS}}.class, args);
    }
}
