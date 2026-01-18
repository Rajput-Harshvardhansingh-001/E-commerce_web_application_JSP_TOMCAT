<%@ page import="java.util.*,javax.servlet.http.*, javax.servlet.*,java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="foreachstyle.css">
    <title>Document</title>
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
            <center><h1>Product Details</h1></center>
            <hr>
            <br>
            <%
                String product_name = request.getParameter("title");
                String desc = request.getParameter("description");
                String orignal_price = request.getParameter("orignal_price");
                String offer = request.getParameter("offer");
                String product_image = request.getParameter("product_img");
                String final_price = request.getParameter("finalprice");
            %>
            <div class="product-box">
                <div class="product-img">
                    <img class="bigimage" src="<%= product_image%>" alt="error">
                </div>
                <div class="description">
                    <div class="title">
                    <h2><%= product_name%></h2>
                    </div>
                    <div class="product-info">
                        <p id="desc"><%= desc%></p>
                        <p><b>Status:</b> </p>
                        <p><b>Category:</b></p>
                        <p><b>Return Policy:</b></p>
                    </div>
                    <div class="pricing">
                            <div class="price"><p>&#8377 <%= final_price%></p></div>
                            <div class="orignal-price">&#8377 <%= orignal_price%></div>
                            <div class="offer"><%= offer%>%off</div>
                    </div>
                    <div class="payment-mode">
                        <b>Payment mode available</b>
                        <div class="mode_available">
                            <div class="mode-box">
                                <img  class="payment-mode-img" src="./images/cod.svg" alt="error">
                                <span>cash on delivery</span>
                            </div>
                            <div class="mode-box">
                                <img class="payment-mode-img" src="./images/refund.svg" alt="error">
                                <span>retrun available</span>
                            </div>
                            <div class="mode-box">
                                <img class="payment-mode-img" src="./images/free-shipping.svg" alt="error">
                                <span>free shipping</span>
                            </div>
                        </div>
                    </div>
                    <div class="function-btn">
                        <a href="cartpage.jsp?pimg=<%= product_image%>&pname=<%= product_name%>&fprice=<%= final_price%>"><input type="submit" name="buynow" value="Buy Now"></a>
                        <a href="addtocart.jsp?pimg=<%= product_image%>&pname=<%= product_name%>&fprice=<%= final_price%>"><input type="submit" name="addtocart" value="Add To Cart"></a>
                    </div>
                </div>
            </div>
            </div>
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
            <center><p>© 2025 - Present StudySync. All rights reserved</p></center>
        </div>
    </div>
</body>
</html>