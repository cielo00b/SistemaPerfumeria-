package sistemaperfumeria;

import controller.LoginController;
import dao.UsuarioDAO;
import model.Usuario;
import view.LoginView;

public class SistemaPerfumeria {

    public static void main(String[] args) {
        
        LoginView vista = new LoginView();
        UsuarioDAO dao = new UsuarioDAO();
        Usuario modelo = new Usuario();

        //inicia el controlador del login
        new LoginController(modelo, dao, vista);

        //configura y muestra la ventana
        vista.setVisible(true);
        vista.setLocationRelativeTo(null); // Esto centra la ventana en la pantalla
    }
}