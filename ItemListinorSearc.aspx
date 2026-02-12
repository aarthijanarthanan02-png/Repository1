<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ItemListinorSearc.aspx.cs" Inherits="ItemListinorSearc" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        h1 {
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        td {
            padding: 10px;
        }

        /* Style for the search button */
       #Button1 {
    background-color: Gray;
    color: white;
    border: none;
    padding: 10px 20px;
    text-align: center;
    text-decoration: none;
    display: inline-block;
    font-size: 16px;
    cursor: pointer;
    border-radius: 5px;
    transition: background-color 0.3s, color 0.3s; /* Add transition for smooth effect */
}

#Button1:hover {
    background-color: White;
    color: Black;
    border: 2px solid Gray;
}


        /* Add your other styles here */
        /* For example, style for GridView rows and cells */
        #GridView1 {
            width: 100%;
            border: 1px solid #ddd;
            margin-top: 20px;
        }

        #GridView1 th, #GridView1 td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        #GridView1 th {
            background-color: ;
            color: white;
        }

        /* Customize as needed */
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="background-color: #ECECEC">
            <center>
                <h1>Search Lost & Found Category</h1>

              
                            <asp:Label ID="Label1" runat="server" Text="Search by Category"></asp:Label>
                            <asp:DropDownList
                                ID="DropDownList1"
                                runat="server"
                                DataSourceID="SqlDataSource2"
                                DataTextField="Category"
                                DataValueField="Category">
                            </asp:DropDownList>
                       <br />
                       <br />
                            <asp:Button ID="Button1" runat="server" Text="Search"  CssClass="search-button"  />
                         
            </center>
            <div>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#DEDFDE" 
                    BorderStyle="None" BorderWidth="1px" CellPadding="4" ForeColor="Black" 
                    GridLines="Vertical">
                    <AlternatingRowStyle BackColor="White" />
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
                        <asp:TemplateField HeaderText="ImagePath">
                            <EditItemTemplate>
                                <asp:TextBox ID="TextBox1" runat="server" Text='<%# Eval("ImagePath") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" 
                                    ImageUrl='<%# Eval("ImagePath") %>'  Style="width: 50px; height: 50px;"  />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle BackColor="#CCCC99" />
                    <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                    <RowStyle BackColor="#F7F7DE" />
                    <SelectedRowStyle BackColor="#CE5D5A" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#FBFBF2" />
                    <SortedAscendingHeaderStyle BackColor="#848384" />
                    <SortedDescendingCellStyle BackColor="#EAEAD3" />
                    <SortedDescendingHeaderStyle BackColor="#575357" />
                </asp:GridView>
                <p>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:ReportConnectionString20 %>" 
                        SelectCommand="SELECT * FROM [it2] WHERE ([Category] = @Category)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="DropDownList1" Name="Category" 
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </p>
                <p>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:ReportConnectionString19 %>" 
                        SelectCommand="SELECT DISTINCT [Category], [ItemName] FROM [it2]"></asp:SqlDataSource>
                </p>
            </div>
        </div>
    </form>
</body>
</html>
