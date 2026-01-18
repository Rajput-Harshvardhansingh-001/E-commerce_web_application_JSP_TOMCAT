<%@ page import="java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="logindesign.css">
</head>
<body>
        <header>
        <nav class="navbar">
            <div class="logo">
                <a href="index.jsp">ShopLuxe</a>
            </div>
            <ul class="nav-links-left">
                <li><a href="index.html">Home</a></li>
                <li><a href="products.jsp">products</a></li>
                <li class="dropdown">
                    <a href="#">Category</a>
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
        <div class="container">
            <div class="side-img">
                <img src="./images/login-bg.jpg" alt="error">
            </div>
            <div class="login-form">
                <form action="loginses" method="get">
                    <fieldset>
                        <center><legend><h1>Login</h1></legend></center>
                        <hr>
                        <%
                            String mail = request.getParameter("usermail");
                            if(mail!=null){
                                %>
                                <br>
                                <center><i>invalid User, Please Register first!</i></center>
                                <hr>
                                <%
                            }
                        %>
                        <div class="mail-pwd">
                            <label for="Email">Email address</label>
                            <input type="email" name="usermail" id="Email">
                            <label for="mailpswd">Password</label>
                            <input type="password" name="pswd" id="mailpswd">
                        </div>

                         <input type="submit" name="login-submit" value="Login">
                         <br>
                         <hr>
                        
                         <div class="alter">
                            <a href=""><p>Forgot Password</p></a>
                            <span>Don't have an account?<a href="register.html">create one</a></span>
                         </div>
                    </fieldset>
                </form>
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
                <center><p>© 2025 - Present ShopLuxe. All rights reserved</p></center>
            </div>
        </div>

</body>
</html>