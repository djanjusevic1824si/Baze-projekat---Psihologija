package ui;

import service.UserService;

import javax.swing.*;
import java.awt.*;

public class LoginFrame extends JFrame {
    private JTextField usernameField;
    private JPasswordField passwordField;
    private JButton loginButton;
    private JButton registerButton;

    public LoginFrame() {
        this.setTitle("Login");
        this.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        this.setSize(350, 180);
        this.setLocationRelativeTo(null);

        usernameField = new JTextField();
        passwordField = new JPasswordField();
        loginButton = new JButton("Login");
        registerButton = new JButton("Register");

        JPanel panel = new JPanel(new GridLayout(4, 2, 10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        panel.add(new JLabel("Username: "));
        panel.add(usernameField);

        panel.add(new JLabel("Password:"));
        panel.add(passwordField);

        panel.add(new JLabel(""));
        panel.add(loginButton);

        panel.add(new JLabel(""));
        panel.add(registerButton);

        loginButton.addActionListener(e -> {
            String username = usernameField.getText();
            String password = new String(passwordField.getPassword());

            if(username.isEmpty() || password.isEmpty()) {
                return;
            }

            UserService userService = new UserService();

            boolean success = userService.login(username, password);

            if(success) {
                this.dispose();
                LaboratorijaFrame laboratorijaFrame = new LaboratorijaFrame(username, "users.txt");
                laboratorijaFrame.setLocationRelativeTo(null);
                laboratorijaFrame.setVisible(true);
            } else {
                JOptionPane.showMessageDialog(
                        this,
                        "Pogresno korisnicko ime ili lozinka"
                );

                passwordField.setText(null);
            }
        });

        registerButton.addActionListener(e -> {
            RegisterFrame registerFrame = new RegisterFrame();
            this.dispose();
        });

        this.add(panel);
        this.setVisible(true);
    }
}
