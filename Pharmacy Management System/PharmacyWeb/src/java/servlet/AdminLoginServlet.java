package servlet;

import common.model.UserDTO;
import common.service.PharmacyService;
import rmi.client.RMIClient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        // =====================================================
        // EMPTY CHECK
        // =====================================================

        if (username == null
                || password == null
                || username.trim().isEmpty()
                || password.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-login.jsp?error=1"
            );

            return;
        }

        try {

            PharmacyService service =
                    RMIClient.getService();

            // =====================================================
            // LOGIN
            // =====================================================

            UserDTO result =
                    service.login(
                            username.trim(),
                            password
                    );

            // =====================================================
            // IMPORTANT
            //
            // Your login() method currently returns UserDTO.
            // So we check the returned object.
            // =====================================================

            if (result != null
                    && result.getRole() != null
                    && "admin".equalsIgnoreCase(
                            result.getRole().trim()
                    )) {

                HttpSession session =
                        request.getSession(true);

                session.setAttribute(
                        "username",
                        result.getUsername() != null
                                ? result.getUsername()
                                : username.trim()
                );

                session.setAttribute(
                        "role",
                        "admin"
                );

                // Admin login success -> Dashboard
                response.sendRedirect(
                        request.getContextPath()
                        + "/DashboardServlet"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin-login.jsp?error=1"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-login.jsp?error=1"
            );
        }
    }
}