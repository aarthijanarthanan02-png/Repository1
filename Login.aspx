<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Style.css" rel="stylesheet" type="text/css" />
</head>
<body class="body">

        <div class="login-box">
        <!-- Add this line within the <div class="login-box"> element or wherever you want the image -->
<img src="path/to/your/image/example.jpg" alt="Description of the image" class="custom-image" />

    <form action="">
    <h2>Login</h2>
    <div class="input-box">
    <span class="icon">
    <ion-icon name="people-circle"></ion-icon></span>
    <input type="username" required>
    <label>Username</label>
    </div>
    
    <div class="input-box">
    <span class="icon">
    <ion-icon name="lock-closed"></ion-icon>
    </span>
    <input type="password" required>
    <label>Password</label>
    </div>
    <div class="remember-forgot">
        <Label><input type="checkbox" />Remember me</Label>
        <a href="#">Forgot Password?</a>
    </div>
    <button type="submit">Login</button>
    <div class="register-link"><p>Don't have an account?<a href="#">Register</a></p></div>
     </form>
    </div>
    
   <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>
</body>
</html>
