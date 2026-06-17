package usuarios;

import com.intuit.karate.junit5.Karate;

class UsuariosRunner {
    @Karate.Test
    Karate todos() {
        return Karate.run().relativeTo(getClass());
    }
}
