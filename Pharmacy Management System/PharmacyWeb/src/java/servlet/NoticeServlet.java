package servlet;

import common.model.Notification;
import common.service.PharmacyService;
import rmi.client.RMIClient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/NoticeServlet")
public class NoticeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    // =====================================================
    // GET - SHOW NOTICES
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // =========================================
            // GET RMI SERVICE
            // =========================================

            PharmacyService service =
                    RMIClient.getService();


            // =========================================
            // GET NOTICES FROM DATABASE
            // =========================================

            List<Notification> notifications =
                    service.getAllNotifications();


            if (notifications == null) {

                notifications =
                        new ArrayList<>();
            }


            // =========================================
            // SEND TO JSP
            // =========================================

            request.setAttribute(
                    "notifications",
                    notifications
            );


            // =========================================
            // OPEN NOTICE PAGE
            // =========================================

            request.getRequestDispatcher(
                    "/notice.jsp"
            ).forward(
                    request,
                    response
            );


        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Cannot load notices."
            );
        }
    }


    // =====================================================
    // POST - CLEAR NOTICES
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);


        // =========================================
        // ADMIN CHECK FOR CLEAR
        // =========================================

        if (session == null
                || !"admin".equalsIgnoreCase(
                        String.valueOf(
                                session.getAttribute("role")
                        )
                )) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/NoticeServlet"
            );

            return;
        }


        String action =
                request.getParameter("action");


        if ("clear".equalsIgnoreCase(action)) {

            try {

                PharmacyService service =
                        RMIClient.getService();


                /*
                 * Clear all notifications from database
                 */

                service.clearNotifications();


            } catch (Exception e) {

                e.printStackTrace();

                RMIClient.reset();
            }
        }


        response.sendRedirect(
                request.getContextPath()
                + "/NoticeServlet"
        );
    }
}