package servlet;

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

@WebServlet("/SalesServlet")
public class SalesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            PharmacyService service =
                    RMIClient.getService();

            String keyword =
                    request.getParameter("keyword");

            List<Sale> sales;

            if (keyword == null ||
                    keyword.trim().isEmpty()) {

                sales = service.getAllSales();

            } else {

                sales = service.searchSales(
                        keyword.trim()
                );
            }

            if (sales == null) {
                sales = new ArrayList<Sale>();
            }

            request.setAttribute(
                    "sales",
                    sales
            );

            request.setAttribute(
                    "keyword",
                    keyword
            );

            request.getRequestDispatcher(
                    "/sales.jsp"
            ).forward(
                    request,
                    response
            );

        } catch (Exception e) {

            e.printStackTrace();

            RMIClient.reset();

            request.setAttribute(
                    "error",
                    "Cannot load sales."
            );

            request.setAttribute(
                    "sales",
                    new ArrayList<>()
            );

            request.getRequestDispatcher(
                    "/sales.jsp"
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

        doGet(request, response);
    }
}