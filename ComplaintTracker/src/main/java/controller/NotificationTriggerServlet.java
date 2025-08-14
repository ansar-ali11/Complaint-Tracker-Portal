//package controller;
//
//import java.io.IOException;
//
//import javax.servlet.ServletException;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//
//public class NotificationTriggerServlet {
//
//	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String email = request.getParameter("email");
//        String message = request.getParameter("message");
//
//        try {
//            LambdaTriggerUtil.notifyAdmin(email, message);
//            response.getWriter().write("Notification sent successfully.");
//        } catch (Exception e) {
//            e.printStackTrace();
//            response.getWriter().write("Error sending notification.");
//        }
//    }
//}
