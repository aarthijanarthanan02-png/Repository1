<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Amailtoalluser.aspx.cs" Inherits="Amailtoalluser" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 75%;
            margin-top: 0px;
            background-color: #FFFF99;
        }
        .style2
        {
            width: 205px;
            height: 38px;
        }
        .style3
        {
            width: 205px;
            height: 58px;
        }
        .style4
        {
            height: 58px;
        }
        .style5
        {
            width: 205px;
            height: 48px;
        }
        .style6
        {
            height: 48px;
        }
        .style7
        {
            width: 205px;
            height: 42px;
        }
        .style8
        {
            height: 42px;
        }
        .style9
        {
            height: 38px;
        }
    </style>
</head>
<body bgcolor="#ECECEC">
    <form id="form1" runat="server">
    <div>
    <center>
    <h3>Sending Email to All the Registered Users </h3>
    
        <br />
    
    </center>
    </div><center>
    <table border="1" class="style1">
        <tr>
            <td class="style2">
                Total Registered Users</td>
            <td class="style9">
                <asp:Label ID="Label1" runat="server" style="font-weight: 700" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style7">
                Your Email Subject</td>
            <td class="style8">
                <asp:TextBox ID="TextBox1" runat="server" TextMode="MultiLine" Width="451px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style5">
                Your Message</td>
            <td class="style6">
                <asp:TextBox ID="TextBox2" runat="server" Height="34px" TextMode="MultiLine" 
                    Width="446px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style3">
            </td>
            <td class="style4">
                <asp:Button ID="Button1" runat="server" 
                    style="font-weight: 700; background-color: #99FF99" Text="Send" 
                    onclick="Button1_Click" />
            &nbsp; 
                <asp:Button ID="Button2" runat="server"  style="font-weight: 700; background-color: #99FF99" onclick="Button2_Click" Text="Back" />
            </td>
        </tr>
    </table></center>
    <asp:Label ID="Label2" runat="server" Text=" " style="font-weight: 700"></asp:Label>
    </form>
</body>
</html>
