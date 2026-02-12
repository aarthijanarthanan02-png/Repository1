<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Forget.aspx.cs" Inherits="Forget" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <link href="StyleSheet.css" rel="stylesheet" type="text/css" />
</head>
<body class="body">
    
 <div class="loginbox">
 <form id="form1" runat="server">
  <h2>Enter Email to get your Password</h2> 
     <asp:TextBox ID="TextBox2" runat="server" CssClass="txtemail" Placeholder="User Name"></asp:TextBox><br /><br />
          <asp:TextBox ID="TextBox1" runat="server" CssClass="txtemail" Placeholder="Email"></asp:TextBox><br />
          <asp:Button ID="Button1" runat="server" Text="Send" 
               onclick="Button1_Click" CssClass="btnsubmit" /> <br />
        <asp:Label ID="Label1" runat="server" Text=" " ForeColor="" ></asp:Label>
    </form></div>


</body>
</html>
