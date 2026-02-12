<%@ Page Language="C#" AutoEventWireup="true" CodeFile="VStatusCeck.aspx.cs" Inherits="VStatusCeck" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 65%;
            margin-bottom: 0px;
            background-color: #FFFFCC;
        }
        .style5
        {
            width: 224px;
            height: 63px;
        }
        .style6
        {
            width: 224px;
            height: 71px;
        }
        .style7
        {
            width: 137px;
            height: 63px;
        }
        .style8
        {
            width: 137px;
            height: 71px;
        }
        .style9
        {
            width: 65%;
            height: 213px;
        }
        .style12
        {
            height: 45px;
        }
        .style13
        {
            height: 57px;
        }
        .style14
        {
            height: 55px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <center>
    <h1>Check Status of Complaints</h1>
    
        <br />
        <table border="1" class="style1">
            <tr>
                <td align="center" class="style7">
                    Your Complaint ID</td>
                <td class="style5">
                    <asp:TextBox ID="TextBox1" runat="server" Height="50px" Width="273px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="style8">
                </td>
                <td class="style6">
                    <asp:Button ID="Button1" runat="server" 
                        style="font-weight: 700; background-color: #FFFF99" Text="Check Status" 
                        onclick="Button1_Click" />
                </td>
            </tr>
            
        </table>
        <asp:Label ID="Label1" runat="server" Text=" " style="font-weight: 700"></asp:Label></center>
    
        <br />
    
    </div>
  
    <div> <center>
    <table class="style9">
        <tr>
            <td class="style14">
                <asp:Label ID="Label2" runat="server" Text=" " style="font-weight: 700"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style13">
                <asp:Label ID="Label3" runat="server" Text=" "></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="style12">
                <asp:Panel ID="Panel1" runat="server" BackColor="#CCCCCC" Height="105px" 
                    Visible="False">
                    <asp:Label ID="Label4" runat="server" Text=" "></asp:Label>
                </asp:Panel>
            </td>
        </tr>
    </table>
    </center>
    
    </div>
     </form>
</body>
</html>
