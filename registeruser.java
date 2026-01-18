import java.sql.*;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;
import java.security.SecureRandom;

@MultipartConfig(maxFileSize = 1024 * 1024 * 5) // 5MB
public class registeruser extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String mob = request.getParameter("ph");
        String customer_name = request.getParameter("cname");
        String useremail = request.getParameter("mail");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("State");
        String pincode = request.getParameter("pincode");
        String pwd = request.getParameter("pwd");
        String confirm_pwd = request.getParameter("cpwd");

        if (!pwd.equals(confirm_pwd)) {
            out.println("<p style='color:red;'>Passwords do not match!</p>");
            request.getRequestDispatcher("register.jsp").include(request, response); // Stay on register page
            return;
        }

        Part filePart = request.getPart("cimg");
        InputStream fileContent = filePart.getInputStream();

        String db_url = "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(db_url);
            PreparedStatement ps = con.prepareStatement("insert into users values(?,?,?,?,?,?,?,?,?,?)");

            ps.setInt(1, getRandomNumber()); // Generate a unique customer ID
            ps.setString(2, customer_name);
            ps.setString(3, mob);
            ps.setString(4, useremail);
            ps.setString(5, address);
            ps.setString(6, city);
            ps.setString(7, state);
            ps.setString(8, pincode);
            ps.setString(9, confirm_pwd);
            ps.setBinaryStream(10, fileContent);

            int a = ps.executeUpdate();

            if (a > 0) {
               // HttpSession session = request.getSession();
               // session.setAttribute("customer_name", customer_name);
                response.sendRedirect("userlogin.jsp");
            } else {
                out.println("<p style='color:red;'>Internal error! Registration failed.</p>");
                request.getRequestDispatcher("register.jsp").include(request, response); // Stay on register page
            }

        } 
        
        catch (Exception e) {
            e.printStackTrace();
            out.println("<p style='color:red;'>An unexpected error occurred: " + e.getMessage() + "</p>");
            request.getRequestDispatcher("register.jsp").include(request, response); // Stay on register page
        }
    }

    // Generate a unique customer ID (replace with a better implementation)
    // private int generateCustomerId() {
    // In a real application, you would use a more robust method
    // to generate unique IDs, such as an auto-incrementing database column
    // or a UUID. This is just a placeholder.
    // return (int) (System.currentTimeMillis() % 1000000); // Not truly unique!
    // }

    private int getRandomNumber() {
        // Generates a random integer between 0 (inclusive) and 999999 (inclusive)
        SecureRandom secureRandom = new SecureRandom();
		return secureRandom.nextInt(1_000_000);
    }

}
