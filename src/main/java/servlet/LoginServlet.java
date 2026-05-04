package servlet;

import dao.UserDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();

        if (dao.login(email, password)) {
            HttpSession session = req.getSession();
            session.setAttribute("user", email);
            res.sendRedirect("home.jsp");
        } else {
            res.getWriter().println("Invalid Credentials");
        }
    }
}
