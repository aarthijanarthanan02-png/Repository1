<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TransLogin.aspx.cs" Inherits="TransLogin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">

    </script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <link href="csslogin.css" rel="stylesheet" type="text/css" />
           </head>
<body class="body">
             <div class="loginbox">
             <img src="img/download.png" alt="Alternate Text" class="user" />
            <h2>LOGIN</h2><br />
            <form id="Form1" runat="server">
                <asp:Label ID="Label1" runat="server" Text="User Name" CssClass="lb1email" 
                    ForeColor="White"/>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="txtemail" Placeholder="Enter Email" /> <br />
    
                <asp:Label ID="Label2" runat="server" Text="Password" CssClass="lb1pass" 
                    ForeColor="White"/>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="txtpass" Placeholder="***********" TextMode="Password" /> <br />

            <asp:CheckBox ID="CheckBox1" runat="server" Text="Remember me" ForeColor="White"/>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           <!-- <asp:HyperLink ID="HyperLink1" runat="server" text="Forgot Password?" 
                   NavigateUrl="~/Forget.aspx" ForeColor="White"/>-->
    
                <asp:Button ID="Button1" runat="server" Text="Sign In" CssClass="btnsubmit" onclick="Button1_Click1" /><br />
    
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    
                <asp:LinkButton ID="LinkButton1" runat="server" 
                    Text="Don't have an account? Click here" CssClass="register" ForeColor="White" 
                    PostBackUrl="~/Register.aspx" /> 
                <br />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <br />
            </form>
        </div>
         
             <asp:AdRotator ID="AdRotator1" runat="server" 
                 AdvertisementFile="~/XMLFileadd.xml" Height="100%" Width="150%" />
         
</body>
</html>
