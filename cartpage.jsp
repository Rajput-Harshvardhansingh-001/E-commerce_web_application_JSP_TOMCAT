<%@ page import="java.sql.*, java.util.Base64, javax.servlet.http.*, javax.servlet.*" %>
<!-- this page will open on clicking 'buy now' button-->
            <%
              String pimg = request.getParameter("pimg");
              String pname = request.getParameter("pname");
              float fprice = Float.parseFloat(request.getParameter("fprice"));
            %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <title>Document</title>
    <link rel="stylesheet" href="cartdesign.css">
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
                <li><a href="register.html">Register</a></li>
                <li><a href="adminlogin.html">Admin</a></li>
            </ul>
        </nav>
    </header>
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
                    <td><img src="<%= pimg%>" alt="Product 1"></td>
                    <td><%= pname%></td>
                     <td><%= fprice%></td>
                        <td>
                            <div class="quantity-control">
                            <button onclick="decreaseQuantity(this)">-</button>
                            <span class="qtyvalue">1</span>
                            <button onclick="increaseQuantity(this)">+</button>
                            </div>
                        </td>
                        <td class="totalp" data-price="<%= fprice %>">&#8377;<%= fprice %></td>


                    </tr>
                    <tr>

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
                        String db_url =  "jdbc:mysql://localhost/shoppingsite?user=root&password=openMySql802001";
                        Connection con = DriverManager.getConnection(db_url);
                        PreparedStatement ps2 = con.prepareStatement("SELECT * FROM users WHERE email = ?");
                        ps2.setString(1,usermail);
                        ResultSet rs2 = ps2.executeQuery();
                        while(rs2.next()){
                            %>
                            <p><strong><%= rs2.getString("username")%></strong></p>
                            <p><%= rs2.getString("email")%></p>
                            <p><%= rs2.getString("contact")%></p>
                            <p><%= rs2.getString("address")%></p>
                            <p><%= rs2.getString("city")%></p>
                            <p><%= rs2.getString("pincode")%></p>
                            <p><%= rs2.getString("state")%></p>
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
        <article class="product-item" role="listitem">
          <img 
            src="<%= pimg%>" 
            alt="Purple T-Shirt - Front View" 
            class="product-image"
          />
          <div class="product-info">
            <div class="product-name"><%= pname%></div>
            <div class="product-variant"></div>
          </div>
          <div class="product-qty-price">
            <div class="qty-label">Qty</div>
            <div class="qtyvalue">1</div>
            <div class="totalp" data-price="<%= fprice %>">&#8377;<%= fprice %></div>
          </div>
        </article>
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
       <div class="totalp" data-price="<%= fprice %>"><%= fprice %></div>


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

 <!-- Quantity control script -->
<script>
function increaseQuantity(btn) {
    const qtySpan = btn.parentElement.querySelector('.qtyvalue');
    let count = parseInt(qtySpan.textContent);
    count += 1;
    qtySpan.textContent = count;
    updateTotalPrices(count);
}

function decreaseQuantity(btn) {
    const qtySpan = btn.parentElement.querySelector('.qtyvalue');
    let count = parseInt(qtySpan.textContent);
    if (count > 1) {
        count -= 1;
        qtySpan.textContent = count;
        updateTotalPrices(count);
    }
}

function updateTotalPrices(quantity) {
    // Get all elements with class 'totalp'
    const totalpElements = document.querySelectorAll('.totalp');
    totalpElements.forEach(el => {
        const basePrice = parseFloat(el.getAttribute('data-price'));
        const totalPrice = basePrice * quantity;
        el.textContent =  "\u20B9"+totalPrice.toFixed(2);
    });
}
</script>



</body>
</html>