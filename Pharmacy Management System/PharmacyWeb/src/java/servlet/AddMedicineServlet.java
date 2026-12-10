package servlet;

import common.model.Medicine;
import common.service.PharmacyService;
import rmi.client.RMIClient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AddMedicineServlet")
public class AddMedicineServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    // =====================================================
    // POST
    // Save New Medicine
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");


        // =====================================================
        // GET SESSION
        // =====================================================

        HttpSession session =
                request.getSession(false);


        // =====================================================
        // ADMIN ONLY
        // =====================================================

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

            // =================================================
            // GET FORM DATA
            // =================================================

            String name =
                    request.getParameter("name");

            String genericName =
                    request.getParameter("genericName");

            String form =
                    request.getParameter("form");

            String quantityParam =
                    request.getParameter("quantity");

            String priceParam =
                    request.getParameter("price");

            String expiryDateParam =
                    request.getParameter("expiryDate");


            // =================================================
            // VALIDATE MEDICINE NAME
            // =================================================

            if (name == null
                    || name.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=name"
                );

                return;
            }


            // =================================================
            // VALIDATE GENERIC NAME
            // =================================================

            if (genericName == null
                    || genericName.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=generic"
                );

                return;
            }


            // =================================================
            // VALIDATE FORM
            // =================================================

            if (form == null
                    || form.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=form"
                );

                return;
            }


            // =================================================
            // VALIDATE QUANTITY
            // =================================================

            if (quantityParam == null
                    || quantityParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=quantity"
                );

                return;
            }


            // =================================================
            // VALIDATE PRICE
            // =================================================

            if (priceParam == null
                    || priceParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=price"
                );

                return;
            }


            // =================================================
            // VALIDATE EXPIRY DATE
            // =================================================

            if (expiryDateParam == null
                    || expiryDateParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=expiry"
                );

                return;
            }


            // =================================================
            // PARSE QUANTITY
            // =================================================

            int quantity;

            try {

                quantity =
                        Integer.parseInt(
                                quantityParam.trim()
                        );

            } catch (NumberFormatException e) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=invalid"
                );

                return;
            }


            // =================================================
            // PARSE PRICE
            // =================================================

            double price;

            try {

                price =
                        Double.parseDouble(
                                priceParam.trim()
                        );

            } catch (NumberFormatException e) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=invalid"
                );

                return;
            }


            // =================================================
            // CHECK QUANTITY
            // =================================================

            if (quantity < 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=quantity"
                );

                return;
            }


            // =================================================
            // CHECK PRICE
            // =================================================

            if (price < 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=price"
                );

                return;
            }


            // =================================================
            // PARSE EXPIRY DATE
            // =================================================

            java.sql.Date expiryDate;

            try {

                expiryDate =
                        java.sql.Date.valueOf(
                                expiryDateParam.trim()
                        );

            } catch (IllegalArgumentException e) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=expiry"
                );

                return;
            }


            // =================================================
            // CREATE MEDICINE OBJECT
            // =================================================

            Medicine medicine =
                    new Medicine();


            medicine.setName(
                    name.trim()
            );


            medicine.setGenericName(
                    genericName.trim()
            );


            medicine.setCategory(
                    form.trim()
            );


            medicine.setQuantity(
                    quantity
            );


            medicine.setPrice(
                    price
            );


            medicine.setExpiryDate(
                    expiryDate
            );


            // =================================================
            // CONNECT TO RMI SERVER
            // =================================================

            PharmacyService service =
                    RMIClient.getService();


            // =================================================
            // SEND REQUEST TO RMI SERVER
            // =================================================

            boolean success =
                    service.addMedicine(
                            medicine
                    );


            // =================================================
            // SUCCESS
            // =================================================

            if (success) {

                // ---------------------------------------------
                // Go back to Medicine List
                // ---------------------------------------------

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?success=added"
                );

            } else {

                // ---------------------------------------------
                // Add failed
                // ---------------------------------------------

                response.sendRedirect(
                        request.getContextPath()
                        + "/add-medicine.jsp?error=failed"
                );
            }


        } catch (Exception e) {

            // =================================================
            // SERVER / RMI ERROR
            // =================================================

            e.printStackTrace();


            // Reset RMI connection

            RMIClient.reset();


            response.sendRedirect(
                    request.getContextPath()
                    + "/add-medicine.jsp?error=server"
            );
        }
    }


    // =====================================================
    // GET
    // Direct access protection
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        HttpSession session =
                request.getSession(false);

        // Only logged-in admin can open Add Medicine page.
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

        request.getRequestDispatcher(
                "/add-medicine.jsp"
        ).forward(
                request,
                response
        );
    }
}