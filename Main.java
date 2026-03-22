import ui.LoginFrame;
import javax.swing.*;

/**
 * Main entry point for the Secure File Sharing System.
 * Sets Swing look-and-feel and launches the login screen.
 */
public class Main {

    public static void main(String[] args) {
        // Set system look and feel for better native appearance
        try {
            UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
        } catch (Exception e) {
            System.err.println("Could not set system look and feel: " + e.getMessage());
        }

        // Set default UI properties for dark theme compatibility
        UIManager.put("OptionPane.background", new java.awt.Color(22, 33, 62));
        UIManager.put("Panel.background", new java.awt.Color(22, 33, 62));
        UIManager.put("OptionPane.messageForeground", new java.awt.Color(236, 240, 241));

        // Launch the login screen on the Event Dispatch Thread
        SwingUtilities.invokeLater(() -> {
            LoginFrame loginFrame = new LoginFrame();
            loginFrame.setVisible(true);
        });
    }
}
