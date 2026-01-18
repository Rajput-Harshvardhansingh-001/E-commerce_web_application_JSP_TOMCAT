<%@ page import="java.sql.*" %>
  <!DOCTYPE html>
  <html lang="en">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="categorypage.css">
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
          <li><a href="products.jsp">Products</a></li>
          <li class="dropdown">
            <a href="foreachcategory.jsp">Category</a>
          </li>
          <li><a href="#">Contact</a></li>
        </ul>

        <!-- 🔍 Search Bar -->
        <div class="search-bar">
          <form action="foreachcategory.jsp" method="get">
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
    <% String search_query=request.getParameter("search"); boolean productfound=false; %>


      <main>
        <div class="container">

          <div class="producttable">
            <center>
              <h2>Products</h2>
            </center>
            <hr>
            <br>
            <div class="product-grid">
              <% String cate=request.getParameter("category"); 
              PreparedStatement ps;
               Connection con=null;
               try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                String db_url="jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001" ;
                con=DriverManager.getConnection(db_url);
                if(search_query !=null && !search_query.trim().equals("")){
                  ps=con.prepareStatement("SELECT * FROM product WHERE title LIKE ?");
                  ps.setString(1,"%" + search_query + "%" ); }
                else{ 
                  ps=con.prepareStatement("select * from product where category=?");
                  ps.setString(1,cate); }
                ResultSet rs=ps.executeQuery();
                while(rs.next()){ 
                  productfound=true;
                  String name=rs.getString("title");
                  float price=rs.getFloat("price");
                  String desc=rs.getString("description");
                  String imgpath=rs.getString("image");
                  int offer=rs.getInt("discount");
                  float discounted_price=(price*offer)/100;
                  float final_price=price - discounted_price; %>
                <a
                  href="foreachproduct.jsp?title=<%= name%>&description=<%= desc%>&finalprice=<%= final_price%>&orignal_price=<%= price%>&product_img=<%= imgpath%>&offer=<%= offer%>">
                  <div class="product-card">

                    <div class="product-img">
                      <img src="<%= imgpath%>" alt="error">
                    </div>

                    <div class="product-desc">
                      <div class="product-name">
                        <p>
                          <%= name%>
                        </p>
                      </div>
                      <div class="desc">
                        <p>
                          <%= desc%>
                        </p>
                      </div>
                      <br>
                      <div class="pricing">
                        <div class="price">
                          <p>&#8377 <%= final_price%>
                          </p>
                        </div>
                        <div class="orignal-price">&#8377 <%= price%>
                        </div>
                        <div class="offer">
                          <%= offer%>%off
                        </div>
                      </div>
                    </div>

                  </div>
                </a>
                <% } if(!productfound){ %>
                  <img id="notfound" src="./images/searchNotfound.jpg" alt="product not found">
                  <style>
                    .product-grid {
                      display: flex;
                      justify-content: center;
                      align-items: center;
                    }
                  </style>
                  <% } } catch(Exception e){out.println(e); } %>
            </div>

          </div>

          <section class="category">
            <center>
              <h1>Shop By Categories</h1>
            </center><br><br>

            <div class="category-container" id="categoryContainer">
              <% try{ 
                Class.forName("com.mysql.cj.jdbc.Driver");
                String db_url="jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001" ;
                Connection conn=DriverManager.getConnection(db_url);
                PreparedStatement ps2=conn.prepareStatement("select image,title from category");
                ResultSet rs2=ps2.executeQuery(); 
                while(rs2.next()){ 
                %>
                <div class="cards">
                  <a href="foreachcategory.jsp?category=<%= rs2.getString("title")%>" class="card_image">
                    <img src="<%= rs2.getString("image")%>" class="card_image cimg1" alt="error with card 1 image"
                    loading="lazy">
                    <center>
                      <p>
                        <%= rs2.getString("title")%>
                      </p>
                    </center>
                  </a>
                </div>
                <% } } catch(Exception e){out.println(e);} %>

            </div>
            <div class="moving-btn">
              <button onclick="moveLeft()">&#8592;</button>
              <button onclick="moveRight()">&#8594;</button>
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
          <center>
            <p>© 2025 - Present StudySync. All rights reserved</p>
          </center>
        </div>
      </div>
  </body>
<script>
  const container = document.getElementById('categoryContainer');

  function moveLeft() {
    console.log("Before scroll left:", container.scrollLeft);
    container.scrollLeft = Math.max(0, container.scrollLeft - 300);
    console.log("After scroll left:", container.scrollLeft);
  }

  function moveRight() {
    console.log("Before scroll right:", container.scrollLeft);
    container.scrollLeft = container.scrollLeft + 300;
    console.log("After scroll right:", container.scrollLeft);
  }
</script>
  </html>