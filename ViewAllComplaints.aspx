<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewAllComplaints.aspx.cs" Inherits="ViewAllComplaints" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 68%;
            height: 278px;
        }
        .style2
        {
            width: 211px;
        }
        .style3
        {
            width: 211px;
            height: 92px;
        }
        .style4
        {
            height: 92px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" style="background-color: #ECECEC">
    <div>
        <center><asp:Label ID="Label1" runat="server" Text="User Complaint Registration " 
            style="font-weight: 700; font-size: x-large; text-align: center;"></asp:Label>
</center>


        <br />



    </div><div style="background-color: #ECECEC"><center>
    <table class="style1" style="background-color: #C0C0C0">
        <tr>
            <td class="style2" bgcolor="#FFFF99"> 
                Complaint Registration On</td>
            <td bgcolor="#FFFF99">
                <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
                </td>
        </tr>
        <tr>
            <td class="style2" bgcolor="#FFFF99">
                Name</td>
            <td bgcolor="#FFFF99">
                <asp:TextBox ID="TextBox1" runat="server" Width="217px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style3" bgcolor="#FFFF99">
                Type Your Complaints</td>
            <td class="style4" bgcolor="#FFFF99">
                <asp:TextBox ID="TextBox2" runat="server" Height="82px" TextMode="MultiLine" 
                    Width="325px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="style2" bgcolor="#FFFF99">
                &nbsp;</td>
            <td bgcolor="#FFFF99">
                <asp:Button ID="Button1" runat="server" 
                    style="font-weight: 700; background-color: #66FF66" 
                    Text="Register Complaint" onclick="Button1_Click" />
                <br />
                <br />
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/VStatusCeck.aspx" 
                    style="font-weight: 700">View Status</asp:HyperLink>
            </td>
        </tr>
    </table>
        <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/HomePage.aspx" 
            style="font-weight: 700; color: #000000"> Go Back</asp:HyperLink>
    <asp:Label ID="Label3" runat="server" Text=" "></asp:Label>
    </center></div></form>
    </body>
</html>
