package {{BASE_PACKAGE}}

import org.springframework.boot.autoconfigure.SpringBootApplication
import org.springframework.boot.runApplication

@SpringBootApplication
class {{MAIN_CLASS}}

fun main(args: Array<String>) {
    runApplication<{{MAIN_CLASS}}>(*args)
}
