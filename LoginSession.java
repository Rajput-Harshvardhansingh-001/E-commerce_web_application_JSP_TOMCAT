import javax.servlet.*;
import java.io.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
@WebServlet("/loginses")
public class LoginSessions extends HttpServlet {
    public void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
		PrintWriter out = res.getWriter();
		res.setContentType("text/html");
		String usermail = req.getParameter("usermail");
		String pswd = req.getParameter("pswd");
		
		try{
			Class.forName("com.mysql.cj.jdbc.Driver");
			String db_url = "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";
			Connection con = DriverManager.getConnection(db_url);
			PreparedStatement ps = con.prepareStatement("select * from users where email=? AND password=?");
			ps.setString(1,usermail);
			ps.setString(2,pswd);
			ResultSet rs = ps.executeQuery();
			RequestDispatcher rd = null;
			if(rs.next()){
				HttpSession session = req.getSession();
                session.setAttribute("usermail", usermail);
                res.sendRedirect("index.jsp");
			}
			else{
				out.println("<p style='color:red;'>error occured! Login failed! Try again.</p>");
				req.getRequestDispatcher("userlogin.jsp").include(req, res); 
			}
			
		}
		catch(Exception e){out.println(e);}
    }
}
