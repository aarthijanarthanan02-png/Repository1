<%@ Page Language="C#" AutoEventWireup="true" CodeFile="aReport.aspx.cs" Inherits="aReport" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title></title>
    <style type="text/css">
        .style1
        {
            width: 60%;
            height: 108px;
        }
        .style2
        {
            height: 33px;
        }
        .style3
        {
            height: 93px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" 
            Height="112px" onselectedindexchanged="DataList1_SelectedIndexChanged" 
            RepeatColumns="5" Width="214px">
            <ItemTemplate>
                <table class="style1">
                    <tr>
                        <td bgcolor="#FFFFCC" class="style2">
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("Category") %>'></asp:Label>
                            <br />
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("ItemName") %>'></asp:Label>
                            <br />
                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("DateLostFound") %>'></asp:Label>
                            <br />
                        </td>
                    </tr>
                    <tr>
                        <td class="style3">
                            <asp:ImageButton ID="ImageButton1" runat="server" Height="100px" 
                                ImageUrl='<%# Eval("ImagePath") %>' Width="100px" />
                        </td>
                    </tr>
                </table>
                <br />
                <br />
            </ItemTemplate>
        </asp:DataList>
        <br />
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString26 %>" 
            SelectCommand="SELECT * FROM [it]"></asp:SqlDataSource>
    
    </div>
    </form>
</body>
</html>

