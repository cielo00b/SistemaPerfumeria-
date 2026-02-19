package controller;

import dao.UsuarioDAO;
import model.Usuario;
import view.LoginView;
import view.SystemView;
import javax.swing.JOptionPane;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class LoginController implements ActionListener {
    private Usuario user;
    private UsuarioDAO userDAO;
    private LoginView loginView;

    public LoginController(Usuario user, UsuarioDAO userDAO, LoginView loginView) {
        this.user = user;
        this.userDAO = userDAO;
        this.loginView = loginView;
        this.loginView.btnLogin.addActionListener(this);
    }

    @Override
     public void actionPerformed(ActionEvent e) {
 
    String nombre = loginView.txtUsuario.getText();
    String clave  = String.valueOf(loginView.txtPassword.getPassword());

    if (nombre.isEmpty() || clave.isEmpty()) {
        JOptionPane.showMessageDialog(null, "¡Debes llenar todos los campos!");
    } else {
        //llamar al DAO para ver si el usuario existe
        user = userDAO.login(nombre, clave);

        //y si el nombre no es nulo, es que entró con éxito
        if (user.getNombre() != null) {
            SystemView principal = new SystemView();
            principal.setVisible(true); // Abrimos la ventana principal
            loginView.dispose();        // Cerramos la actual
        } else {
            JOptionPane.showMessageDialog(null, "Usuario o clave mal escritos");
        }
      }
   }
}