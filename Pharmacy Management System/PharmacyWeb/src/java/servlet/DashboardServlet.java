package servlet;

import common.model.Medicine;
import common.model.Sale;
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

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // =================================================
            // RMI SERVICE
            // =================================================

            PharmacyService service =
                    RMIClient.getService();


            // =================================================
            // DASHBOARD COUNTS
            // =================================================

            int totalMedicines =
                    service.getTotalMedicines();


            int totalStock =
                    service.getTotalStock();


            int lowStock =
                    service.getLowStock();


            // =================================================
            // MEDICINES
            // =================================================

            List<Medicine> medicines =
                    service.getAllMedicines();


            // =================================================
            // SALES
            // =================================================

            List<Sale> sales =
                    service.getAllSales();


            // =================================================
            // SEND DATA TO JSP
            // =================================================

            request.setAttribute(
                    "totalMedicines",
                    totalMedicines
            );


            request.setAttribute(
                    "totalStock",
                    totalStock
            );


            request.setAttribute(
                    "lowStock",
                    lowStock
            );


            request.setAttribute(
                    "medicines",
                    medicines
            );


            request.setAttribute(
                    "sales",
                    sales
            );


            // =================================================
            // OPEN DASHBOARD
            // =================================================

            request.getRequestDispatcher(
                    "/dashboard.jsp"
            ).forward(
                    request,
                    response
            );


        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();


            request.setAttribute(
                    "error",
                    "Cannot connect to RMI Server."
            );


            request.setAttribute(
                    "totalMedicines",
                    0
            );


            request.setAttribute(
                    "totalStock",
                    0
            );


            request.setAttribute(
                    "lowStock",
                    0
            );


            request.setAttribute(
                    "medicines",
                    new ArrayList<Medicine>()
            );


            request.setAttribute(
                    "sales",
                    new ArrayList<Sale>()
            );


            request.getRequestDispatcher(
                    "/dashboard.jsp"
            ).forward(
                    request,
                    response
            );
        }
    }


    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(
                request,
                response
        );
    }
}