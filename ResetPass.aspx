<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ResetPass.aspx.cs" Inherits="ResetPass" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="StyleSheet.css" rel="stylesheet" type="text/css" /> 
</head>
<body class="bodybody">
 <div class="loginbox">
    <form id="form1" runat="server">
      <h2>Reset Password</h2>
        <asp:TextBox ID="TextBox1" runat="server" CssClass="txtemail" Placeholder="New Password"></asp:TextBox><br />
        <asp:TextBox ID="TextBox2" runat="server" CssClass="txtemail" Placeholder="Confirm Password"></asp:TextBox><br />
        <asp:Button ID="Button1" runat="server" Text="Button" CssClass="btnsubmit" 
          onclick="Button1_Click"/> 
   
     </form>
    </div>
   
</body>
</html>
