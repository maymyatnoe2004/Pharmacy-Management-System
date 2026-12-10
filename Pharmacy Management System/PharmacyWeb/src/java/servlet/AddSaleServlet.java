package servlet;

import common.model.Medicine;
import common.model.Sale;
import common.model.SaleItem;
import common.service.PharmacyService;
import rmi.client.RMIClient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AddSaleServlet")
public class AddSaleServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    // =====================================================
    // GET
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            PharmacyService service =
                    RMIClient.getService();


            List<Medicine> medicines =
                    service.getAllMedicines();


            request.setAttribute(
                    "medicines",
                    medicines
            );


            request.getRequestDispatcher(
                    "/add-sale.jsp"
            ).forward(
                    request,
                    response
            );


        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();


            response.sendRedirect(
                    request.getContextPath()
                    + "/SalesServlet?error=server"
            );
        }
    }


    // =====================================================
    // POST
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding(
                "UTF-8"
        );


        try {

            String[] medicineIds =
                    request.getParameterValues(
                            "medicineId"
                    );


            String[] quantities =
                    request.getParameterValues(
                            "quantity"
                    );


            String paymentMethod =
                    request.getParameter(
                            "paymentMethod"
                    );


            // =================================================
            // VALIDATION
            // =================================================

            if (medicineIds == null ||
                    quantities == null ||
                    medicineIds.length == 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/AddSaleServlet?error=required"
                );

                return;
            }


            if (medicineIds.length !=
                    quantities.length) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/AddSaleServlet?error=invalid"
                );

                return;
            }


            List<SaleItem> items =
                    new ArrayList<>();


            PharmacyService service =
                    RMIClient.getService();


            // =================================================
            // BUILD SALE ITEMS
            // =================================================

            for (int i = 0;
                 i < medicineIds.length;
                 i++) {


                if (medicineIds[i] == null ||
                        quantities[i] == null ||
                        medicineIds[i]
                                .trim()
                                .isEmpty() ||
                        quantities[i]
                                .trim()
                                .isEmpty()) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/AddSaleServlet?error=required"
                    );

                    return;
                }


                int medicineId;

                int quantity;


                try {

                    medicineId =
                            Integer.parseInt(
                                    medicineIds[i]
                                            .trim()
                            );


                    quantity =
                            Integer.parseInt(
                                    quantities[i]
                                            .trim()
                            );


                } catch (NumberFormatException e) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/AddSaleServlet?error=invalid"
                    );

                    return;
                }


                if (medicineId <= 0 ||
                        quantity <= 0) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/AddSaleServlet?error=quantity"
                    );

                    return;
                }


                // ---------------------------------------------
                // Check medicine
                // ---------------------------------------------

                Medicine medicine =
                        service.getMedicineById(
                                medicineId
                        );


                if (medicine == null) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/AddSaleServlet?error=medicine"
                    );

                    return;
                }


                // ---------------------------------------------
                // Check stock
                // ---------------------------------------------

                if (quantity >
                        medicine.getQuantity()) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/AddSaleServlet?error=stock"
                    );

                    return;
                }


                // ---------------------------------------------
                // Create item
                // ---------------------------------------------

                SaleItem item =
                        new SaleItem();


                item.setMedicineId(
                        medicine.getId()
                );


                item.setMedicineName(
                        medicine.getName()
                );


                item.setQuantity(
                        quantity
                );


                item.setUnitPrice(
                        medicine.getPrice()
                );


                item.setSubtotal(
                        medicine.getPrice()
                        * quantity
                );


                items.add(item);
            }


            // =================================================
            // CHECK DUPLICATE MEDICINES
            // =================================================

            for (int i = 0;
                 i < items.size();
                 i++) {

                for (int j = i + 1;
                     j < items.size();
                     j++) {

                    if (items.get(i)
                            .getMedicineId()
                            ==
                        items.get(j)
                            .getMedicineId()) {

                        response.sendRedirect(
                                request.getContextPath()
                                + "/AddSaleServlet?error=duplicate"
                        );

                        return;
                    }
                }
            }


            // =================================================
            // CREATE SALE HEADER
            // =================================================

            Sale sale =
                    new Sale();


            if (paymentMethod == null ||
                    paymentMethod.trim().isEmpty()) {

                paymentMethod = "Cash";
            }


            sale.setPaymentMethod(
                    paymentMethod
            );


            // =================================================
            // CALCULATE TOTAL
            // =================================================

            double total = 0.0;


            for (SaleItem item : items) {

                total +=
                        item.getSubtotal();
            }


            sale.setTotalAmount(
                    total
            );


            // =================================================
            // SAVE SALE
            // =================================================

            boolean success =
                    service.addSale(
                            sale,
                            items
                    );


            if (success) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/SalesServlet?success=added"
                );

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/AddSaleServlet?error=failed"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();


            response.sendRedirect(
                    request.getContextPath()
                    + "/AddSaleServlet?error=server"
            );
        }
    }
}