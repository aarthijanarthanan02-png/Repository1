<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     
       </head>
<body style="height: 640px">
    <form id="form1" runat="server">
   <div style= "background-image: url('img/imm.jpg'); height: 655px; background-repeat: no-repeat;  background-size: cover;>
      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
      <img src="img/user.png" alt="Alternate Text" style="height: 130px; width: 121px"  />
    <center>
      


        <table>
            <asp:ImageButton ID="ImageButton1" runat="server" Height="100px" 
                ImageUrl="~/img/user.png" Width="100px" />  
                 <h2>SIGNUP</h2>

                <tr>
            <td class="style1">Id</td>
            <td>
                <asp:TextBox ID="TextBox9" runat="server" Width="196px"></asp:TextBox></td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ErrorMessage="*" ControlToValidate="TextBox9" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>

            <tr>
            <td class="style1">Firstname</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" Width="196px"></asp:TextBox></td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ErrorMessage="*" ControlToValidate="TextBox1" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>

                <tr>
            <td class="style1">Lastname</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" Width="197px"></asp:TextBox></td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ErrorMessage="*" ControlToValidate="TextBox2" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
                 
                <tr>
            <td class="style1">Email</td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server" Width="197px"></asp:TextBox></td>
                <td>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                        ErrorMessage="*" ControlToValidate="TextBox3" ForeColor="Red" 
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator></td>
                </tr>
                <tr>
            <td class="style1">Gender</td>
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server" Width="199px">
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                    
                </asp:DropDownList>
                    </td></tr>
                <tr>
            <td class="style1">Address</td>
            <td>
                <asp:TextBox ID="TextBox5" runat="server" Width="198px"></asp:TextBox></td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ErrorMessage="*" ControlToValidate="TextBox5" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
            <td class="style1">Phone</td>
            <td>
                <asp:TextBox ID="TextBox6" runat="server" Width="196px"></asp:TextBox></td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                        ErrorMessage="*" ControlToValidate="TextBox6" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
            <td class="style1">Password</td>
            <td>
                <asp:TextBox ID="TextBox7" runat="server" Width="198px" TextMode="Password"></asp:TextBox></td>
                 <td>
                     &nbsp;</td>
                     <td></td>
                     </tr>
                <tr>
            <td class="style1">Confirm Password</td>
            <td>
                <asp:TextBox ID="TextBox8" runat="server" Width="195px" TextMode="Password"></asp:TextBox></td>
                 <td>
                     
                     <asp:CompareValidator ID="CompareValidator1" runat="server" 
                         ErrorMessage="*" ControlToCompare="TextBox8" 
                         ControlToValidate="TextBox7" ValueToCompare="textbox8" ForeColor="Red"></asp:CompareValidator></td></tr>
        </table>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button1" runat="server" Text="Signup" onclick="Button1_Click" 
            BackColor="White" style="height: 26px"/>
        &nbsp;&nbsp;
        <br />
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/TrsptLog.aspx">Have an account? Click here</asp:HyperLink><br />
        <asp:Label ID="Label1" runat="server" Text=" "></asp:Label>
  </center> 

   </div>
    </form>
</body>
</html>

