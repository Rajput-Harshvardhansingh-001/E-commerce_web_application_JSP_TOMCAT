<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="registerdesign.css">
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
                <li><a href="userlogin.jsp" >Login</a></li>
                <li><a href="register.jsp">Register</a></li>
                <li><a href="adminlogin.html">Admin</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <section class="container"> 
            <div class="side-img">
                <img src="./images/side-regitration-bg.jpg" alt="error">
            </div>
          <div class="form-container">
    <form method="post" action="registration"  enctype="multipart/form-data" novalidate>

      <legend>Register</legend>

      <div class="phno">
        <label for="ph">Mobile Number</label>
        <input type="text" name="ph" id="ph" required autocomplete="tel" pattern="[0-9+-\s]{7,15}" title="Enter a valid phone number" />
      </div>

      <div class="customer">
        <label for="cname">Full Name</label>
        <input type="text" name="cname" id="cname" required autocomplete="name" />
      </div>

      <div class="email">
        <label for="mail">Email</label>
        <input type="email" name="mail" id="mail" required autocomplete="email" />
      </div>

      <div class="cadd">
        <label for="address">Address</label>
        <input type="text" name="address" id="address" required autocomplete="street-address" />
      </div>

      <div class="cites">
        <label for="city">City</label>
        <input type="text" name="city" id="city" required autocomplete="address-level2" />
      </div>

      <div class="state">
        <label for="State">State</label>
        <input type="text" name="State" id="State" required autocomplete="address-level1" />
      </div>

      <div class="pin">
        <label for="pincode">PinCode</label>
        <input type="text" name="pincode" id="pincode" required pattern="[0-9]{4,10}" title="Enter a valid pin code" autocomplete="postal-code" />
      </div>

      <div class="pswd">
        <label for="pwd">Password</label>
        <input type="password" name="pwd" id="pwd" required autocomplete="new-password" />
      </div>

      <div class="cnfrmpwd">
        <label for="cpwd">Confirm Password</label>
        <input type="password" name="cpwd" id="cpwd" required autocomplete="new-password" />
      </div>

      <div class="user-img">
        <div class="img-ip">
          <label for="cimg">Upload your image</label>
          <input type="file" name="cimg" accept="image/*" id="cimg" onchange="previewImage(event)" required />
        </div>
        <div class="review-img">
          <img id="imagePreview" src="#" alt="Image Preview" />
        </div>
      </div>

      <input type="submit" value="Submit" />
    </form>
  </div>

        </section>

       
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


     <script>
    function previewImage(event) {
      const image = document.getElementById('imagePreview');
      if(event.target.files.length > 0) {
        image.style.display = 'block';
        image.src = URL.createObjectURL(event.target.files[0]);
      } else {
        image.style.display = 'none';
        image.src = '#';
      }
    }
  </script>


</body>
</html>