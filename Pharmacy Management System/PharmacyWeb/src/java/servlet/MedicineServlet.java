package servlet;

import common.model.Medicine;
import common.model.Notification;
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
import java.util.ArrayList;
import java.util.List;

@WebServlet("/MedicineServlet")
public class MedicineServlet extends HttpServlet {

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

            String action =
                    request.getParameter("action");

            // =================================================
            // EDIT
            // =================================================

            if ("edit".equals(action)) {

                if (!isAdmin(request)) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=admin_only"
                    );

                    return;
                }

                String idString =
                        request.getParameter("id");

                if (idString != null
                        && !idString.trim().isEmpty()) {

                    try {

                        int id =
                                Integer.parseInt(
                                        idString.trim()
                                );

                        Medicine medicine =
                                service.getMedicineById(id);

                        if (medicine != null) {

                            request.setAttribute(
                                    "editMedicine",
                                    medicine
                            );

                        } else {

                            request.setAttribute(
                                    "error",
                                    "Medicine not found."
                            );
                        }

                    } catch (NumberFormatException e) {

                        request.setAttribute(
                                "error",
                                "Invalid medicine ID."
                        );
                    }
                }
            }

            // =================================================
            // SEARCH
            // =================================================

            String keyword =
                    request.getParameter("keyword");

            List<Medicine> medicines;

            if (keyword == null
                    || keyword.trim().isEmpty()) {

                medicines =
                        service.getAllMedicines();

            } else {

                String searchText =
                        keyword.trim().toLowerCase();

                List<Medicine> allMedicines =
                        service.getAllMedicines();

                medicines =
                        new ArrayList<Medicine>();

                for (Medicine medicine : allMedicines) {

                    String medicineName =
                            medicine.getName();

                    String genericName =
                            medicine.getGenericName();

                    String form =
                            medicine.getCategory();

                    boolean nameMatch =
                            medicineName != null
                            && medicineName
                                    .toLowerCase()
                                    .contains(searchText);

                    boolean genericMatch =
                            genericName != null
                            && genericName
                                    .toLowerCase()
                                    .contains(searchText);

                    boolean formMatch =
                            form != null
                            && form
                                    .toLowerCase()
                                    .contains(searchText);

                    if (nameMatch
                            || genericMatch
                            || formMatch) {

                        medicines.add(medicine);
                    }
                }

                // =================================================
                // NOT FOUND
                // =================================================

                if (medicines.isEmpty()) {

                    String searchedMedicine =
                            keyword.trim();

                    String notFoundMessage =
                            "No medicine found for \""
                            + searchedMedicine
                            + "\".";

                    request.setAttribute(
                            "notFound",
                            notFoundMessage
                    );

                    // =================================================
                    // SAVE NOTICE TO DATABASE
                    // =================================================

                    saveAdminNotice(
                            service,
                            searchedMedicine
                    );
                }
            }

            // =================================================
            // SEND DATA TO JSP
            // =================================================

            request.setAttribute(
                    "medicines",
                    medicines
            );

            request.setAttribute(
                    "keyword",
                    keyword
            );

            request.setAttribute(
                    "isAdmin",
                    isAdmin(request)
            );

            request.getRequestDispatcher(
                    "/medicines.jsp"
            ).forward(
                    request,
                    response
            );

        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            request.setAttribute(
                    "error",
                    "Cannot load medicines. "
                    + e.getMessage()
            );

            request.setAttribute(
                    "medicines",
                    new ArrayList<Medicine>()
            );

            request.setAttribute(
                    "isAdmin",
                    isAdmin(request)
            );

            request.getRequestDispatcher(
                    "/medicines.jsp"
            ).forward(
                    request,
                    response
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

        request.setCharacterEncoding("UTF-8");

        if (!isAdmin(request)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/MedicineServlet?error=admin_only"
            );

            return;
        }

        String action =
                request.getParameter("action");

        try {

            PharmacyService service =
                    RMIClient.getService();

            // =================================================
            // ADD
            // =================================================

            if ("add".equals(action)) {

                Medicine medicine =
                        createMedicineFromRequest(request);

                boolean success =
                        service.addMedicine(medicine);

                if (success) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?success=added"
                    );

                } else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=add"
                    );
                }

                return;
            }

            // =================================================
            // UPDATE
            // =================================================

            if ("update".equals(action)) {

                String idString =
                        request.getParameter("id");

                if (idString == null
                        || idString.trim().isEmpty()) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=invalid_id"
                    );

                    return;
                }

                int id;

                try {

                    id =
                            Integer.parseInt(
                                    idString.trim()
                            );

                } catch (NumberFormatException e) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=invalid_id"
                    );

                    return;
                }

                Medicine medicine =
                        createMedicineFromRequest(request);

                medicine.setId(id);

                boolean success =
                        service.updateMedicine(medicine);

                if (success) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?success=updated"
                    );

                } else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=update"
                    );
                }

                return;
            }

            // =================================================
            // DELETE
            // =================================================

            if ("delete".equals(action)) {

                String idString =
                        request.getParameter("id");

                if (idString == null
                        || idString.trim().isEmpty()) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=invalid_id"
                    );

                    return;
                }

                int id;

                try {

                    id =
                            Integer.parseInt(
                                    idString.trim()
                            );

                } catch (NumberFormatException e) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/MedicineServlet?error=invalid_id"
                    );

                    return;
                }

                boolean success =
                        service.deleteMedicine(id);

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

                return;
            }

            // =================================================
            // UNKNOWN ACTION
            // =================================================

            response.sendRedirect(
                    request.getContextPath()
                    + "/MedicineServlet?error=unknown"
            );

        } catch (IllegalArgumentException e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/MedicineServlet?error=invalid"
            );

        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            response.sendRedirect(
                    request.getContextPath()
                    + "/MedicineServlet?error=server"
            );
        }
    }

    // =====================================================
    // CHECK ADMIN
    // =====================================================

    private boolean isAdmin(
            HttpServletRequest request) {

        HttpSession session =
                request.getSession(false);

        if (session == null) {
            return false;
        }

        Object role =
                session.getAttribute("role");

        if (role == null) {
            return false;
        }

        return "admin".equalsIgnoreCase(
                role.toString()
        );
    }

    // =====================================================
    // CREATE MEDICINE
    // =====================================================

    private Medicine createMedicineFromRequest(
            HttpServletRequest request)
            throws Exception {

        String name =
                request.getParameter("name");

        String genericName =
                request.getParameter("generic_name");

        String form =
                request.getParameter("form");

        String quantityString =
                request.getParameter("quantity");

        String priceString =
                request.getParameter("price");

        String expiryDateString =
                request.getParameter("expiry_date");

        if (name == null
                || name.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Medicine name is required"
            );
        }

        if (genericName == null
                || genericName.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Generic name is required"
            );
        }

        if (form == null
                || form.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Form is required"
            );
        }

        if (quantityString == null
                || quantityString.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Quantity is required"
            );
        }

        if (priceString == null
                || priceString.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Price is required"
            );
        }

        if (expiryDateString == null
                || expiryDateString.trim().isEmpty()) {

            throw new IllegalArgumentException(
                    "Expiry date is required"
            );
        }

        int quantity =
                Integer.parseInt(
                        quantityString.trim()
                );

        double price =
                Double.parseDouble(
                        priceString.trim()
                );

        Date expiryDate =
                Date.valueOf(
                        expiryDateString.trim()
                );

        if (quantity < 0) {

            throw new IllegalArgumentException(
                    "Quantity cannot be negative"
            );
        }

        if (price < 0) {

            throw new IllegalArgumentException(
                    "Price cannot be negative"
            );
        }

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

        return medicine;
    }

    // =====================================================
    // SAVE ADMIN NOTICE TO DATABASE
    // =====================================================

    private void saveAdminNotice(
            PharmacyService service,
            String medicineName)
            throws Exception {

        Notification notification =
                new Notification();

        notification.setMedicineName(
                medicineName
        );

        notification.setMessage(
                "Medicine \""
                + medicineName
                + "\" was not found."
        );

        notification.setRead(false);

        service.addNotification(
                notification
        );
    }
}
