<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Admin.aspx.cs" Inherits="Admin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body style="height: 640px">
    <form id="form1" runat="server">
     
   <div style= "background-image: url('img/photo%20A.jpeg'); height: 655px; background-repeat: no-repeat;  background-size: cover;">

    <center style="height: 652px; width: 1271px"><br />
    
    <br />
        <asp:Image ID="Image1" runat="server" Height="121px" 
            ImageUrl="~/img/login_icon.png" Width="115px" />
     <h2 style="color: #FFFFFF">Admin Login</h2> 
    <table>
       
    <tr>
    <td>
        <asp:Label ID="Label2" runat="server" Text="Username" ForeColor="White"></asp:Label></td><td>
        <asp:TextBox ID="TextBox1" runat="server" ForeColor="Black" placeholder="Enter Username"></asp:TextBox></td>
    </tr>
    <tr><td>
        <asp:Label ID="Label3" runat="server" Text="Password" ForeColor="White"></asp:Label></td>
        <td>
        <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" ForeColor="Black" placeholder="Password"></asp:TextBox> </td>
           <td> 
               <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ErrorMessage="*" ControlToValidate="TextBox2" ForeColor="#FF3300"></asp:RequiredFieldValidator>
        </td></tr>
        <tr>
    <td>
        <asp:Label ID="Label4" runat="server" Text="Email" ForeColor="White"></asp:Label></td><td>
        <asp:TextBox ID="TextBox3" runat="server" ForeColor="Black" placeholder="Email" ></asp:TextBox></td>

        <td>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                ControlToValidate="TextBox3" ErrorMessage="*" ForeColor="Red" 
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
            </td>
    </tr>
    </table> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        <asp:Button ID="Button1" runat="server" Text="login" onclick="Button1_Click" 
            style="font-size: medium; font-weight: 700" /> 
    &nbsp;&nbsp;
       
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Home.aspx" 
            style="color: #CCFFFF">Home</asp:HyperLink>
        <br />
            <br />
            <br /> <asp:Label ID="Label1" runat="server" Text=" " ForeColor="Red" ></asp:Label>
        </center>
    </div>
    </form>
</body>
</html>
