package runners;
import com.intuit.karate.junit5.Karate;

public class UsuariosRunner {

    @Karate.Test
    Karate testUsuarios() {
        return Karate.run("classpath:features/usuarios").relativeTo(getClass());
    }
}
