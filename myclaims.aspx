<%@ Page Language="C#" AutoEventWireup="true" CodeFile="myclaims.aspx.cs" Inherits="myclaims" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 99%;
            height: 245px;
            margin-top: 0px;
        }
        .style2
        {
            height: 46px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div style="background-color: #ECECEC">
       <center style="background-color: #C0C0C0"> 
           <asp:Label ID="Label4" runat="server" Text="Your Claims" 
            style="font-weight: 700; text-align: center; font-size: x-large;"></asp:Label></center>
            <div><center>
        <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" 
            RepeatColumns="10" RepeatDirection="Horizontal" 
            onitemcommand="DataList1_ItemCommand" CellPadding="4" ForeColor="#333333">
            <AlternatingItemStyle BackColor="White" />
            <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <ItemStyle BackColor="#E3EAEB" />
            <ItemTemplate>
                &nbsp;<br /> <br />
                <table align="center" class="style1">
                    <tr>
                        <td align="center">
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("Category") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("ItemName") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("DateLostFound") %>'></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ImagePath") %>' 
                                Height="100px" Width="100px" />
                        </td>
                    </tr>
                    <tr>
                        <td align="center" class="style2">
                           <asp:Button ID="Button1" runat="server" Text="View Details" 
    CommandName="viewdetail" style="font-weight: 700" 
    CommandArgument='<%# Eval("ImagePath") %>' 
    onclick="Button1_Click" />

                        </td>
                    </tr>
                </table>
            </ItemTemplate>
            <SelectedItemStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
        </asp:DataList>
        </center>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString29 %>" 
            SelectCommand="SELECT [Category], [ItemName], [ImagePath], [DateLostFound] FROM [it2]">
        </asp:SqlDataSource>
    
    </div>
    <div>
      <center>  <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/HomePage.aspx" 
            style="color: #000000; font-weight: 700">Go Back</asp:HyperLink></center></div>
    </form>
</body>
</html>



