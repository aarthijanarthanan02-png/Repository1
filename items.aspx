<%@ Page Language="C#" AutoEventWireup="true" CodeFile="items.aspx.cs" Inherits="items" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <h1>View Items</h1>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" 
                    SortExpression="MobileNo" />
                <asp:BoundField DataField="Address" HeaderText="Address" 
                    SortExpression="Address" />
                <asp:BoundField DataField="State" HeaderText="State" SortExpression="State" />
                <asp:BoundField DataField="AdType" HeaderText="AdType" 
                    SortExpression="AdType" />
                <asp:BoundField DataField="Category" HeaderText="Category" 
                    SortExpression="Category" />
                <asp:BoundField DataField="ItemName" HeaderText="ItemName" 
                    SortExpression="ItemName" />
                <asp:BoundField DataField="LocationPlace" HeaderText="LocationPlace" 
                    SortExpression="LocationPlace" />
                <asp:BoundField DataField="DateLostFound" HeaderText="DateLostFound" 
                    SortExpression="DateLostFound" />
                <asp:BoundField DataField="ItemDescription" HeaderText="ItemDescription" 
                    SortExpression="ItemDescription" />
                <asp:TemplateField HeaderText="imagePath">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Eval("ImagePath") %>'></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ImagePath") %>'  Style="width: 50px; height: 50px;"  />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <asp:Image ID="Image1" runat="server" Height="100px" 
                    ImageUrl='<%# Eval("ImagePath") %>' Width="100px" />
            </EmptyDataTemplate>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString10 %>" 
            SelectCommand="SELECT * FROM [it]"></asp:SqlDataSource>
    </div>
    </form>
</body>
</html>
