<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Vreply.aspx.cs" Inherits="Vreply" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 100%;
            height: 542px;
            background-color: #FFFF99;
        }
        .style17
        {
            width: 194px;
            height: 29px;
        }
        .style18
        {
            height: 29px;
        }
        .style19
        {
            width: 194px;
            height: 32px;
        }
        .style20
        {
            height: 32px;
        }
        .style21
        {
            width: 194px;
            height: 25px;
        }
        .style22
        {
            height: 25px;
        }
        .style23
        {
            width: 194px;
            height: 77px;
        }
        .style29
        {
            height: 77px;
        }
        .style30
        {
            width: 194px;
            height: 27px;
        }
        .style31
        {
            height: 27px;
        }
        .style32
        {
            width: 194px;
            height: 26px;
        }
        .style33
        {
            height: 26px;
        }
    </style>
</head>
<body style="height: 706px">
    <form id="form1" runat="server">
    <div style="height: 596px; width: 672px; margin-bottom: 0px;">
    
       <center> <asp:Label ID="Label1" runat="server" 
            style="font-weight: 700; font-size: large" 
            Text=" Reply For Particular Complaints"></asp:Label></center>
        <br />
        <br /><center>
        <table class="style1">
            <tr>
                <td class="style19">
                    Complain ID</td>
                <td class="style20">
                    <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style17">
                    Registered Date and Time</td>
                <td class="style18">
                    <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style32">
                    Customer Name</td>
                <td class="style33">
                    <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style30">
                    Complaint Detail</td>
                <td class="style31">
                    <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style30">
                    Status</td>
                <td class="style31">
                    <asp:Label ID="Label6" runat="server" Text="Label"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style23">
                    Reply</td>
                <td class="style29">
                    <asp:TextBox ID="TextBox1" runat="server" Height="145px" TextMode="MultiLine" 
                        Width="467px" style="margin-left: 0px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="style21">
                </td>
                <td class="style22">
                    <asp:Button ID="Button1" runat="server" Text="Submit" 
                        style="font-weight: 700; background-color: #99FF99" 
                        onclick="Button1_Click" />
                &nbsp;&nbsp;
                    <asp:Button ID="Button2" runat="server" onclick="Button2_Click" Text="Back"/>
                </td>
            </tr>
        </table>
            <asp:Label ID="Label7" runat="server" Text=" "></asp:Label>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" 
                NavigateUrl="~/ViewAllComplaintinadmin.aspx">View All Complaints</asp:HyperLink>
    </center>
    </div>
    </form>
</body>
</html>
