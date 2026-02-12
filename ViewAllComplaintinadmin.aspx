<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewAllComplaintinadmin.aspx.cs" Inherits="ViewAllComplaintinadmin" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body bgcolor="#ECECEC">
    <form id="form1" runat="server">
    <div>
    
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            BackColor="White" BorderColor="#999999" BorderWidth="1px" 
            CellPadding="3" DataSourceID="SqlDataSource1" ForeColor="Black" 
            style="text-align: center" BorderStyle="Solid" GridLines="Vertical">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                <asp:BoundField DataField="complaintid" HeaderText="Complaint ID" 
                    SortExpression="complaintid" />
                <asp:BoundField DataField="registerdatetime" HeaderText="Register datetime" 
                    SortExpression="registerdatetime" />
                <asp:BoundField DataField="cname" HeaderText="Name" SortExpression="cname" />
                <asp:BoundField DataField="complaintdetail" HeaderText="ComplaintDetail" 
                    SortExpression="complaintdetail" />
                <asp:BoundField DataField="status" HeaderText="Status" 
                    SortExpression="status" />
                <asp:TemplateField HeaderText="Reply Option">
                    <ItemTemplate>
                        <asp:Button ID="Button1" runat="server" CommandArgument='<%# Eval("complaintid")%>'   
                            style="font-weight: 700; background-color: #FFFFCC;" Text="Reply" 
                            onclick="Button1_Click" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <FooterStyle BackColor="#CCCCCC" />
            <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#999999" ForeColor="Black" 
                HorizontalAlign="Center" />
            <SelectedRowStyle BackColor="#000099" ForeColor="White" Font-Bold="True" />
            <SortedAscendingCellStyle BackColor="#F1F1F1" />
            <SortedAscendingHeaderStyle BackColor="#808080" />
            <SortedDescendingCellStyle BackColor="#CAC9C9" />
            <SortedDescendingHeaderStyle BackColor="#383838" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString33 %>" 
            SelectCommand="SELECT * FROM [ComplaintDetail] ORDER BY [complaintid] DESC">
        </asp:SqlDataSource>
    
        <br />
    
    </div>
    </form>
</body>
</html>
