<%@ page import="java.sql.*, java.util.Base64, javax.servlet.http.*, javax.servlet.*" %>
<%
    String db_url =  "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";
    String pimg = request.getParameter("pimg");
    String pname = request.getParameter("pname");
    float fprice = Float.parseFloat(request.getParameter("fprice"));
    HttpSession ses = request.getSession(false);
   
   
    if (ses == null) {
%>
        <script>alert("Please login first to add product in cart!");</script>
        response.sendRedirect("userlogin.jsp");
   
<%
    }
    int userid=0000 ;
    int productid;
    if(ses!=null){
        String usermail = (String) ses.getAttribute("usermail");
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(db_url);
            PreparedStatement ps = con.prepareStatement("Select id from users WHERE email=?");
            ps.setString(1,usermail);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                userid = rs.getInt("id");
                PreparedStatement ps1 = con.prepareStatement("Select id from product where title = ?");
                ps1.setString(1,pname);
                ResultSet rs1 = ps1.executeQuery();
                if(rs1.next()){
                    productid = rs.getInt("id");
                    PreparedStatement ps2 = con.prepareStatement("insert into cart values(?,?,?,?,?,?)");
                    ps.setInt(2,userid);
                    ps.setInt(3,productid);
                    ps.setString(4,pname);
                    ps.setDouble(5,fprice);
                    ps.setInt(6,1);
                    ps.setString(7,pimg);
                }
            }
        }
        catch(Exception e){e.printStackTrace();}
    }
   
%>
<%-- 
    here i will fetch session as usermail check whether user logged in or not,
    since user gets this page on clicking a product's add to cart button so first add clicked
    product into customer's cart table then adjacently run show query to fetch all the user's
    cart products with img as html table, write logic to add the all product price
--%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <link rel="stylesheet" href="addtocartdesign.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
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
                if(ses!=null){
                    String usermail = (String) ses.getAttribute("usermail");
                    try{
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection(db_url);
                        PreparedStatement ps3 = con.prepareStatement("SELECT image,username FROM users WHERE email = ?");
                        ps3.setString(1,usermail);
                        ResultSet rs3 = ps3.executeQuery();

                        if (rs3.next()) {
                            byte[] imgBytes = rs3.getBytes("image");
                            String base64Image = Base64.getEncoder().encodeToString(imgBytes);
                            
                    %>
                    <li id="user-sec"><a href="#"><img id="user-pic" src="data:image/jpeg;base64,<%= base64Image %>" alt="User  Image" /></a>
                    <span><%= rs3.getString("username")%></span></li>
                    <%
                    }
                    rs3.close();
                    ps3.close();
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


    <%--can copy the main section of cartpage but first create query to add the clicked 
    product to user's cart , then can follow cartpage.jsp approch , likedesc  fetch the table or
    all the data of user cart product, here the task is to fecth the userid , productid --%>










        <main>
        <center><h1>Cart Page</h1></center>
        <hr>
        <br>
        <div class="container">

            <div class="table-container">
                <table>
                <thead>
                    <tr>
                    <th>Image</th>
                    <th>Item</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total Price</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <%
                        try{
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con = DriverManager.getConnection(db_url);
                            PreparedStatement ps5 = con.prepareStatement("SELECT product_image,title,price FROM cart WHERE user_id = ?");
                            ps5.setInt(1,userid);
                            ResultSet rs5 = ps5.executeQuery();
                            while(rs5.next()){
                                %>
                                <td><img src="<%= rs5.getString("product_image")%>" alt="Product 1"></td>
                                <td><%= rs5.getString("product_name")%></td>
                                <td><%= rs5.getDouble("price")%></td>
                                <td>
                                    <div class="quantity-control">
                                    <button onclick="decreaseQuantity(this)">-</button>
                                    <span class="qtyvalue">1</span>
                                    <button onclick="increaseQuantity(this)">+</button>
                                    </div>
                                </td>
                                <td class="totalp" data-price="">&#8377;</td>
                                <%
                            }
                        }
                        catch(Exception e){e.printStackTrace();}
                        %>

                            


                    </tr>

                </tbody>
                </table>
            </div>


            <aside class="checkout-sidepanel" role="complementary" aria-label="Order summary and delivery details">
            <!-- Delivery Address Section -->
            <section class="section-card" aria-labelledby="delivery-address-title">
            <h2 class="section-header" id="delivery-address-title">
                <span class="material-icons section-icon" aria-hidden="true">location_on</span>
                Delivery Address
            </h2>
            <div class="delivery-detail" role="contentinfo" aria-live="polite">
                <%
                String usermail = (String) ses.getAttribute("usermail");
                try{
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection(db_url);
                        PreparedStatement ps4 = con.prepareStatement("SELECT * FROM users WHERE email = ?");
                        ps4.setString(1,usermail);
                        ResultSet rs4 = ps4.executeQuery();
                        while(rs4.next()){
                            %>
                            <p><strong><%= rs4.getString("username")%></strong></p>
                            <p><%= rs4.getString("email")%></p>
                            <p><%= rs4.getString("contact")%></p>
                            <p><%= rs4.getString("address")%></p>
                            <p><%= rs4.getString("city")%></p>
                            <p><%= rs4.getString("pincode")%></p>
                            <p><%= rs4.getString("state")%></p>
                            <%
                        }
                    }
                catch(Exception e){out.println(e);}
            %>
                
            </div>


            </section>

    <!-- Payment Section -->
            <section class="section-card" aria-labelledby="payment-details-title">
      <h2 class="section-header" id="payment-details-title">
        <span class="material-icons section-icon" aria-hidden="true">payment</span>
        Payment Details
      </h2>
      <div class="product-list" role="list">
 
             <fieldset class="payment-mode" aria-label="Select payment method">
        <legend style="font-weight: 600; margin-bottom: 8px; color: #4b5563;">Select Payment Method</legend>
        <label>
          <input type="radio" name="paymentMode" value="cod" checked />
          Cash on Delivery
        </label>
        <label>
          <input type="radio" name="paymentMode" value="credit" />
          Credit / Debit Card
        </label>
        <label>
          <input type="radio" name="paymentMode" value="upi" />
          UPI Payment
        </label>
        <label>
          <input type="radio" name="paymentMode" value="wallet" />
          Wallet (Google Pay, Paytm, etc.)
        </label>
        <label>
          <input type="radio" name="paymentMode" value="netbanking" />
          Net Banking
        </label>
      </fieldset>
      </div>
      <div class="payment-summary" aria-label="Total price">
        
       <div class="totalp" data-price=""></div>


      </div>
    </section>

    <!-- Order Now button -->
            <a href="confirmorder.jsp"><button class="order-now-btn" type="button" aria-label="Confirm and place your order " onclick="alert('Are you sure to but this product!')">
      Order Now
    </button></a>
  </aside>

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
