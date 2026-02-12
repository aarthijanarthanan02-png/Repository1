<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReItemGrid.aspx.cs" Inherits="ReItemGrid" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            DataKeyNames="ItemId" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="ItemId" HeaderText="ItemId" ReadOnly="True" 
                    SortExpression="ItemId" />
                <asp:BoundField DataField="ItemType" HeaderText="ItemType" 
                    SortExpression="ItemType" />
                <asp:BoundField DataField="ItemName" HeaderText="ItemName" 
                    SortExpression="ItemName" />
                <asp:BoundField DataField="Details" HeaderText="Details" 
                    SortExpression="Details" />
                <asp:BoundField DataField="TimeFound" HeaderText="TimeFound" 
                    SortExpression="TimeFound" />
                <asp:BoundField DataField="DateFound" HeaderText="DateFound" 
                    SortExpression="DateFound" />
                <asp:BoundField DataField="ImagePath" HeaderText="ImagePath" 
                    SortExpression="ImagePath" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString5 %>" 
            SelectCommand="SELECT * FROM [ReportedItems]"></asp:SqlDataSource>
    </div>
    </form>
</body>
</html>
