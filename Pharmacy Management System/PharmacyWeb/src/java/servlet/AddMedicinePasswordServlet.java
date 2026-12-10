package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AddMedicinePasswordServlet")
public class AddMedicinePasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // The old separate Add Medicine password is no longer used.
    // Admin authentication is handled by AdminLoginServlet.

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session != null
                && "admin".equalsIgnoreCase(
                        String.valueOf(
                                session.getAttribute("role")
                        )
                )) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/AddMedicineServlet"
            );

            return;
        }

        response.sendRedirect(
                request.getContextPath()
                + "/admin-login.jsp"
        );
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
