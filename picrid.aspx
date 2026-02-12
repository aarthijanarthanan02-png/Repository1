<%@ Page Language="C#" AutoEventWireup="true" CodeFile="picrid.aspx.cs" Inherits="picrid" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="Id" SortExpression="Id" />
                <asp:BoundField DataField="NAME" HeaderText="NAME" SortExpression="NAME" />
                <asp:BoundField DataField="fatherName" HeaderText="fatherName" 
                    SortExpression="fatherName" />
                <asp:ImageField DataImageUrlField="UploadPic" HeaderText="UploadPic">
                </asp:ImageField>
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString21 %>" 
            SelectCommand="SELECT * FROM [Table1]"></asp:SqlDataSource>
    </div>
    </form>
</body>
</html>
