package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import DAO.ComplaintDAO;
import util.LambdaTriggerUtil;

@WebServlet("/updateComplaintStatus")
public class UpdateComplaintStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String idParam = request.getParameter("id");
        String status = request.getParameter("status");

        if (idParam == null || idParam.isEmpty() || status == null || status.isEmpty()) {
            response.sendRedirect("error.jsp");
            return;
        }

        try {
            int complaintId = Integer.parseInt(idParam);
            ComplaintDAO.updateStatus(complaintId, status);
            response.sendRedirect("admin-dashboard?updated=1");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
