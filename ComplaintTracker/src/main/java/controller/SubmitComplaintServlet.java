package controller;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import DAO.ComplaintDAO;
import model.Complaint;
import model.User;

@WebServlet("/submitComplaint")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1,   
                 maxFileSize = 1024 * 1024 * 10,         
                 maxRequestSize = 1024 * 1024 * 15)      
public class SubmitComplaintServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");

        // Handle file upload
        Part filePart = request.getPart("file");
        String fileUrl = "no-file";
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            
            // TEMP: Save locally in /uploads
            String uploadPath = getServletContext().getRealPath("") + "uploads";
            Files.createDirectories(Paths.get(uploadPath));
            filePart.write(uploadPath + "/" + fileName);

            fileUrl = "uploads/" + fileName; // This can later be changed to your S3 URL
        }

        try {
            Complaint complaint = new Complaint();
            complaint.setUserId(user.getId());
            complaint.setTitle(title);
            complaint.setDescription(description);
            complaint.setFileUrl(fileUrl);
            complaint.setStatus("Pending");

            ComplaintDAO dao = new ComplaintDAO();
            dao.submitComplaint(complaint);

            response.sendRedirect("student-dashboard.jsp?success=1");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
