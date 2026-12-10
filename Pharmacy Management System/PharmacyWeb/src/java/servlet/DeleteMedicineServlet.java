package servlet;

import common.service.PharmacyService;
import rmi.client.RMIClient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/DeleteMedicineServlet")
public class DeleteMedicineServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =========================================
        // ADMIN CHECK
        // =========================================

        HttpSession session =
                request.getSession(false);

        if (session == null
                || !"admin".equalsIgnoreCase(
                        String.valueOf(
                                session.getAttribute("role")
                        )
                )) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-login.jsp"
            );

            return;
        }

        try {

            // =========================================
            // GET MEDICINE ID
            // =========================================

            String idParam =
                    request.getParameter("id");

            if (idParam == null
                    || idParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=invalid_id"
                );

                return;
            }

            int id;

            try {

                id = Integer.parseInt(
                        idParam.trim()
                );

            } catch (NumberFormatException e) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=invalid_id"
                );

                return;
            }

            if (id <= 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=invalid_id"
                );

                return;
            }

            // =========================================
            // GET RMI SERVICE
            // =========================================

            PharmacyService service =
                    RMIClient.getService();

            // =========================================
            // DELETE MEDICINE BY ID
            // =========================================

            boolean success =
                    service.deleteMedicine(id);

            // =========================================
            // RESULT
            // =========================================

            if (success) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?success=deleted"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=delete"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            // =========================================
            // CHECK DELETE ERROR
            // =========================================

            String message =
                    e.getMessage();

            if (message != null
                    && (
                        message.toLowerCase()
                               .contains("sales")
                        ||
                        message.toLowerCase()
                               .contains("foreign key")
                        ||
                        message.toLowerCase()
                               .contains("constraint")
                        ||
                        message.toLowerCase()
                               .contains("cannot delete")
                    )) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=medicine_used"
                );

            } else {

                RMIClient.reset();

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=delete"
                );
            }
        }
    }


    // =========================================
    // POST REQUEST
    // =========================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}