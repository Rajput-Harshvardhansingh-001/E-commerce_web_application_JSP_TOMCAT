<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet"  href="productpage.css">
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
            <li><a href="#">Products</a></li>
            <li class="dropdown">
              <a href="indextocategory.jsp">Category</a>
            </li>
            <li><a href="#">Contact</a></li>
          </ul>
      
          <!-- 🔍 Search Bar -->
          <div class="search-bar">
            <form action="products.jsp" method="get">
              <input type="text" name="search" placeholder="Search products..." />
            <button type="submit">&#128269;</button>
            </form>
          </div>
      
          <ul class="nav-links-right">
            <li><a href="userlogin.jsp">Login</a></li>
            <li><a href="register.jsp">Register</a></li>
            <li><a href="adminlogin.html">Admin</a></li>
          </ul>
        </nav>
      </header>
       <%
       String search_query = request.getParameter("search");
       boolean productfound = false;
       %>     
       
       
      <main>
          <div class="container">
              <div class="category">
                <center><h2>Category</h2></center>
                <hr>
                <br>
                <table class="category-table">
                  <tr>
                    <td>
                      <a href="products.jsp">All</a>
                    </td>
                  </tr>
                <%
                try{
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    String db_url = "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";
                    Connection con = DriverManager.getConnection(db_url);
                    PreparedStatement ps1 = con.prepareStatement("select title from category");  
                    ResultSet rs1 = ps1.executeQuery();
                    while(rs1.next()){
                    %>
                  <tr>
                    <td><a href="foreachcategory.jsp?category=<%= rs1.getString("title")%>"><%= rs1.getString("title")%></a></td>  
                  </tr>
                  <%}%>
                </table>
              </div>
            
              <div class="producttable">
                <center><h2>Products</h2></center>
                <hr>
                <br>
                <div class="product-grid">
                  <%
                  PreparedStatement ps;
                  if(search_query != null && !search_query.trim().equals("")){
                    ps = con.prepareStatement("SELECT * FROM product WHERE title LIKE ?");
                    ps.setString(1,"%" + search_query + "%");
                  }
                  else{
                    ps = con.prepareStatement("select * from product");
                  }
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()){
                      productfound = true;
                      String name = rs.getString("title");
                      float price = rs.getFloat("price");
                      String desc = rs.getString("description");
                      String imgpath = rs.getString("image");
                      int offer = rs.getInt("discount");
                      float discounted_price = (price*offer)/100;
                      float final_price = price - discounted_price;  
                  %>
                  <a href="foreachproduct.jsp?title=<%= name%>&description=<%= desc%>&finalprice=<%= final_price%>&orignal_price=<%= price%>&product_img=<%= imgpath%>&offer=<%= offer%>">
                    <div class="product-card">
                    
                    <div class="product-img">
                      <img src="<%= imgpath%>" alt="error">
                    </div>
                 
                    <div class="product-desc">
                      <div class="product-name"><p><%= name%></p></div>
                      <div class="desc"><p><%= desc%></p></div>  
                      <br>
                      <div class="pricing">
                        <div class="price"><p>&#8377 <%= final_price%></p></div>
                        <div class="orignal-price">&#8377 <%= price%></div>
                        <div class="offer"><%= offer%>%off</div></div>
                      </div>
                        
                  </div>
                  </a>
                  <%
                    }
                    if(!productfound){
                      %>
                      <img id="notfound" src="./images/searchNotfound.jpg" alt="product not found">
                      <style>
                        .product-grid{
                          display: flex;
                          justify-content: center;
                          align-items: center;
                        }
                      </style>
                      <%
                    }
                  }
                  catch(Exception e){out.println(e);
                  }
                  %>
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