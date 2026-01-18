<%@ page import="java.sql.*,java.util.*,javax.servlet.http.*, javax.servlet.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=\, initial-scale=1.0">
    <title>Choose Category</title>
    <style>
        * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    text-decoration: none;
  }
  
  body {
    height: 100vh;
    max-height: 100%;
    font-family: 'Poppins', sans-serif;
    /* background-color: #dddddd; */
    background: #ee9ca7;  /* fallback for old browsers */
background: -webkit-linear-gradient(to right, #ffdde1, #ee9ca7);  /* Chrome 10-25, Safari 5.1-6 */
background: linear-gradient(to right, #ffdde1, #ee9ca7); /* W3C, IE 10+/ Edge, Firefox 16+, Chrome 26+, Opera 12+, Safari 7+ */

    background-repeat: repeat;
  }
  
  header {
    max-width: 1310px;
    margin: 0 auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1rem;
    margin-bottom: 2rem;
  }
  
  .navbar {
    background-color:#fff8ee;
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
    padding: 1rem 2rem;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  }
  
  .navbar .logo a {
    font-size: 2rem;
    font-weight: bold;
    color: #f39c12;
    text-transform: uppercase;
    transition: all 0.3s ease;
  }
  
  .navbar .logo a:hover {
    color: #e74c3c;
    text-shadow: 0 0 10px rgba(243, 156, 18, 0.8);
  }
  
  .nav-links-left, .nav-links-right {
    list-style: none;
    display: flex;
    gap: 30px;
  }
  
  .nav-links-left a, .nav-links-right a {
    color: #000;
    font-size: 1.2rem;
    transition: 0.3s;
    position: relative;
  }
  
  .nav-links-left a:hover, .nav-links-right a:hover {
    color: #ff9f05;
    transform: scale(1.1);
  }
  
  .nav-links-left a::after, .nav-links-right a::after {
    content: '';
    position: absolute;
    bottom: -5px;
    left: 0;
    width: 0;
    height: 2px;
    background-color: #f39c12;
    transition: width 0.3s ease;
  }
  
  .nav-links-left a:hover::after, .nav-links-right a:hover::after {
    width: 100%;
  }

  .navbar {
    flex-wrap: wrap;
    gap: 1rem;
  }
  main{
    max-width: 1300px;
    margin: 0 auto;
   box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;
  }
  .container{
    max-width: 100%;
    margin: 0 auto;
    display: flex;
    flex-direction: column;
  }


    .category{
    background-image: linear-gradient(135deg, #fdfcfb 0%, #e2d1c3 100%);
    /* background-color: #fffbf5; */
    border: 1px solid rgb(218, 215, 215);
    border-radius: 2px;
    padding: 1rem;
    display: flex;
    flex-direction: column;
    justify-content: center;
  }
  .category-container{
    display: grid;
    grid-template-columns:repeat(3,1fr);
    align-self: center;
    margin-bottom: 2rem;
    row-gap: 9rem;
    column-gap: 12rem;
    padding: 20px;
    scroll-behavior: smooth;
}
.card_image img{
    width: 100%;
  height: auto;
}

.cards .card_image{
  transition: transform 0.3s ease; 
}
.card_image:hover{
  transform: scale(1.1);
}
.cards{
  display: flex;
  justify-content: center;
  width: 10rem;      
  padding: 10px;
  text-align: center;
}
#itemname{
    font-size: 2rem;
    color: #000;
}
h1{
    padding: 2rem;
    font-size: 3.2rem;
    font-family:system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
}
   .footer-container{
  background-image: linear-gradient(to top, #138383 0%, #330867 100%);
  margin: 0 auto;
  padding: 0 2rem;
  display: flex;
  flex-direction: column;
  max-width: 1300px;
  box-shadow: rgba(149, 157, 165, 0.2) 0px 8px 24px;
}
footer{
  width: 98%;
  margin: 0 auto;
  padding: 3.5rem 0.5rem;
  text-align: left;
  display: flex;
  justify-content: space-between;
}
.footer-left{
  width: 34%;
}
.footer-logo-link{
  display: flex;
  align-items: center;
  gap: 1rem;
  font-size: 1.45rem;
  font-weight: bold;
}

.footer-logo-text{
  color: #333;
  font-size: 2rem;
  padding-top: 1.5rem;
}
.social-media-icon{
  height: 5rem;
  width: 1.5rem;
}
.social-media{
  display: flex;
  align-items: center;
  gap: 1rem;
}
.footer-logo{
  width: 5rem;
}

.footer-right-grid{
  width: 60%;
  display: grid;
  grid-template-columns: repeat(4,1fr);
  padding: 1rem 0rem;
}
.footer-grid-column{
  display: flex;
  flex-direction: column;
  padding: 0rem 1.7rem;
  gap: 1.5rem;
}
.footer-grid-column a{
text-decoration: none;
color: #777;
font-size: 0.875rem;
}
.footer-copyright{
  color: var(--gray);
  font-size: 0.685rem;
  padding:0.886rem;
  padding-bottom: 2rem;
  border-top: 1px solid var(--light-gray);
  margin-top: 2rem;
}
@media (max-width:870px) {
  #main-footer{
      display: grid;
      grid-template-columns: 1fr;
  }
  .footer-left{
      margin: auto;
      text-align: center;
  }
  .social-media{
      display: flex;
      justify-content: center;
  }
  .footer-right-grid{
      width: 100%;
  }
}
@media (max-width:550px) {
  .footer-right-grid{
      display: grid;
      grid-template-columns: 1fr 1fr;
      grid-template-rows: 1fr 1fr;
      row-gap: 1.5rem;
      width: 100%;
  }
  .footer-grid-column{
      text-align: center;
  }
  .footer-logo{
      display: flex;
      flex-direction: row;
      justify-content: center;
      margin: auto;
  }
}
    </style>
</head>
<body>
        <header>
        <nav class="navbar">
            <div class="logo">
                <a href="index.jsp">ShopLuxe</a>
            </div>
            <ul class="nav-links-left">
                <li><a href="index.jsp">Home</a></li>
                <li><a href="products.jsp">products</a></li>
                <li class="dropdown">
                    <a href="indextocategory.jsp">Category</a>
                </li>                
                <li><a href="#">Contact</a></li>
            </ul>
            <ul class="nav-links-right">
                <%
                HttpSession ses = request.getSession(false);
                if(ses!=null){
                    String usermail = (String) ses.getAttribute("usermail");
                    try{
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        String db_url =  "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";
                        Connection con = DriverManager.getConnection(db_url);
                        PreparedStatement ps = con.prepareStatement("SELECT image,username FROM users WHERE email = ?");
                        ps.setString(1,usermail);
                        ResultSet rs = ps.executeQuery();

                        if (rs.next()) {
                            byte[] imgBytes = rs.getBytes("image");
                            String base64Image = Base64.getEncoder().encodeToString(imgBytes);
                            
                    %>
                    <li id="user-sec"><a href="#"><img id="user-pic" src="data:image/jpeg;base64,<%= base64Image %>" alt="User  Image" /></a>
                    <span><%= rs.getString("username")%></span></li>
                    <%
                    }
                    rs.close();
                    ps.close();
                    con.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            
                %>
                <li><a href="userlogin.jsp" >Login</a></li>
                <li><a href="register.jsp">Register</a></li>
                <li><a href="adminlogin.html">Admin</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <div class="container">
            <section class="category">
    <center><h1>Categories</h1></center><br><br>

    <div class="category-container" id="categoryContainer">
 <%     try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        String db_url =  "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";
        Connection con = DriverManager.getConnection(db_url);
        PreparedStatement ps2 = con.prepareStatement("select image,title from category");
        ResultSet rs2 = ps2.executeQuery();
        while(rs2.next()){
            %>
            <div class="cards">
                <a href="foreachcategory.jsp?category=<%= rs2.getString("title")%>" class="card_image">
                 <img src="<%= rs2.getString("image")%>" class="card_image cimg1" alt="error with card 1 image" loading="lazy">
                 <center><p id="itemname"><%= rs2.getString("title")%></p></center>
             </a>
            </div>
            <%
        }
    }
    catch(Exception e){out.println(e);}
 %>
        
            </div>


        </section>
        </div>

    </main>

                 <div class="footer-container">
            <footer id="main-footer">
                <div class="footer-left">
                <div class="footer-logo">
                    <a href="#logo" class="footer-logo-link">
                        <img src="./images/ecommerce-svgrepo-com.svg" alt="error" class="footer-logo">
                        <span class="footer-logo-text">ShopLuxe</span>
                    </a>
                </div>
                <div class="social-media">
                    <a href="#" class="social-media-link">
                        <img src="./images/instagram.svg" alt="error" class="social-media-icon">
                    </a>
                    <a href="#" class="social-media-link">
                        <img src="./images/linkedin.svg" alt="error" class="social-media-icon">
                    </a>
                    <a href="#" class="social-media-link">
                        <img src="./images/Microsoft.svg" alt="error" class="social-media-icon">
                    </a>
                    <a href="#" class="social-media-link">
                        <img src="./images/twitter.svg" alt="error" class="social-media-icon">
                    </a>
                </div>
                </div>
                
                
                <div class="footer-right-grid">
                    <div class="footer-grid-column">
                    <h4>Products</h4>
                    <a href="#">Overview</a>
                    <a href="#">Solution</a>
                    <a href="#">Pricing</a>
                    <a href="#">Customer</a>
                    </div>
                    <div class="footer-grid-column">
                        <h4>Company</h4>
                        <a href="">About</a>
                        <a href="">Invester Realation</a>
                        <a href="">Jobs</a>
                        <a href="">Press</a>
                        <a href="">Blog</a>
                    </div>
                    <div class="footer-grid-column">
                        <h4>Support</h4>
                        <a href="">Contact</a>
                        <a href="">Documentaion</a>
                        <a href="">Chat</a>
                        <a href="">FAQ</a>
                    </div>
                    <div class="footer-grid-column">
                        <h4>Legal</h4>
                        <a href="">Terms of Service</a>
                        <a href="">Privacy Policy</a>
                        <a href="">Cookie Setting</a>
                    </div>
                </div>
            </footer>
            <div class="footer-copyright">
                <center><p>© 2025 - Present ShopLuxe. All rights reserved</p></center>
            </div>
        </div>


</body>
</html>