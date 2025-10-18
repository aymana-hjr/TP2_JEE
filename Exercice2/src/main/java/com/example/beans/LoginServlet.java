package com.example.beans;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private Properties users = new Properties();

    @Override
    public void init() throws ServletException {
        super.init();
        try (InputStream input = getServletContext().getResourceAsStream("/WEB-INF/authentication.properties")) {
            users.load(input);
        } catch (IOException e) {
            throw new ServletException("Impossible de charger le fichier users.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String validPassword = users.getProperty(username);

        if (validPassword != null && validPassword.equals(password)) {
            request.getSession().setAttribute("username", username);
            response.sendRedirect("succes.jsp");
        } else {
            response.sendRedirect("erreur.jsp");
        }
    }
}
