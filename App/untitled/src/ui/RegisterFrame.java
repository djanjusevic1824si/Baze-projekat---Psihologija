package ui;

import service.UserService;

import javax.swing.*;
import java.awt.*;

public class RegisterFrame extends JFrame {
    private JTextField usernameField;
    private JPasswordField passwordField;
    private JButton registerButton;

    public RegisterFrame() {
        this.setTitle("Register");
        this.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        this.setSize(450, 230);
        this.setLocationRelativeTo(null);

        usernameField = new JTextField();
        passwordField = new JPasswordField();
        registerButton = new JButton("Register");

        JPanel panel = new JPanel(new GridLayout(3, 2, 10, 10));
        panel.setBorder(BorderFactory.createEmptyBorder(35, 35, 35, 35));

        panel.add(new JLabel("Username: "));
        panel.add(usernameField);

        panel.add(new JLabel("Password:"));
        panel.add(passwordField);

        panel.add(new JLabel(""));
        panel.add(registerButton);

        registerButton.addActionListener(e -> {
            String username = usernameField.getText();
            String password = new String(passwordField.getPassword());

            if(username.isEmpty() || password.isEmpty()) {
                return;
            }

            UserService userService = new UserService();

            boolean success = userService.register(username, password);

            if(success) {
                this.dispose();
                new LoginFrame();
            } else {
                JOptionPane.showMessageDialog(
                        this,
                        "Neuspesno registrovanje!"
                );

                usernameField.setText(null);
                passwordField.setText(null);
            }
        });

        this.add(panel);
        this.setVisible(true);
    }
}
