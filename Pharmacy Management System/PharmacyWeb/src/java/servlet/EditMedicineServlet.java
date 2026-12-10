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
import java.sql.Date;

@WebServlet("/EditMedicineServlet")
public class EditMedicineServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    // =====================================================
    // GET → LOAD MEDICINE
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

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

            String idParam =
                    request.getParameter("id");


            if (idParam == null ||
                    idParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=invalid_id"
                );

                return;
            }


            int id =
                    Integer.parseInt(
                            idParam.trim()
                    );


            PharmacyService service =
                    RMIClient.getService();


            Medicine medicine =
                    service.getMedicineById(id);


            if (medicine == null) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=notfound"
                );

                return;
            }


            request.setAttribute(
                    "medicine",
                    medicine
            );


            request.getRequestDispatcher(
                    "/edit-medicine.jsp"
            ).forward(
                    request,
                    response
            );


        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            response.sendRedirect(
                    request.getContextPath()
                    + "/MedicineServlet?error=load"
            );
        }
    }


    // =====================================================
    // POST → UPDATE MEDICINE
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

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

            int id =
                    Integer.parseInt(
                            request.getParameter("id")
                    );


            String name =
                    request.getParameter("name");


            String genericName =
                    request.getParameter("genericName");


            String form =
                    request.getParameter("form");


            int quantity =
                    Integer.parseInt(
                            request.getParameter("quantity")
                    );


            double price =
                    Double.parseDouble(
                            request.getParameter("price")
                    );


            Date expiryDate =
                    Date.valueOf(
                            request.getParameter(
                                    "expiryDate"
                            )
                    );


            if (id <= 0 ||
                    name == null ||
                    name.trim().isEmpty() ||
                    genericName == null ||
                    genericName.trim().isEmpty() ||
                    form == null ||
                    form.trim().isEmpty() ||
                    quantity < 0 ||
                    price < 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?error=invalid"
                );

                return;
            }


            Medicine medicine =
                    new Medicine();


            medicine.setId(id);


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


            PharmacyService service =
                    RMIClient.getService();


            boolean success =
                    service.updateMedicine(
                            medicine
                    );


            if (success) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/MedicineServlet?success=updated"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/EditMedicineServlet?id="
                        + id
                        + "&error=failed"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            response.sendRedirect(
                    request.getContextPath()
                    + "/MedicineServlet?error=invalid"
            );
        }
    }
}