<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Viewpic.aspx.cs" Inherits="Viewpic" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
     <title>Print Page</title>

      <style>
    /* Button styling */
    button {
      background-color: #3498db;
      color: #ffffff;
      padding: 10px 20px;
      font-size: 16px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s, transform 0.2s;
    }

    /* Hover effect */
    button:hover {
      background-color: #161616;
    }

    /* Click effect */
    button:active {
      transform: scale(0.95);
    }
  </style>

    <script type="text/javascript">
        function PrintPanel() {
            var dataListContent = document.getElementById("<%= DataList1.ClientID %>").innerHTML;
            var printWindow = window.open('', '', 'height=600,width=800');
            printWindow.document.write('<html><head><title>Print Page</title>');
            printWindow.document.write('<style type="text/css">.style1 { width: 98%; height: 227px; } .style2 { width: 163px; text-align: center; } .style3 { width: 100%; }</style>');
            printWindow.document.write('</head><body>');
            printWindow.document.write(dataListContent);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }

    </script>
     <style type="text/css">
        .style1 {
            width: 98%;
            height: 227px;
        }
        .style2 {
            width: 163px;
            text-align: center;
        }
        .style3 {
            width: 100%;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
    <div>
    
        <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" 
            style="margin-right: 47px">
            <ItemTemplate>
                <table class="style1" bgcolor="#ECECEC" border="1">
                    <tr>
                        <td class="style2">
                            <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("ImagePath") %>' 
                                style="text-align: center" Height="100px" Width="100px" />
                        </td>
                        <td>
                            <table class="style3">
                                <tr>
                                    <td>
                                        Name: <asp:Label ID="Label1" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        EmailId: <asp:Label ID="Label2" runat="server" Text='<%# Eval("Email") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Mobile: <asp:Label ID="Label3" runat="server" Text='<%# Eval("MobileNo") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Address: <asp:Label ID="Label4" runat="server" Text='<%# Eval("Address") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        State: <asp:Label ID="Label5" runat="server" Text='<%# Eval("State") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Type: <asp:Label ID="Label6" runat="server" Text='<%# Eval("AdType") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Category: <asp:Label ID="Label7" runat="server" Text='<%# Eval("Category") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Item Name: <asp:Label ID="Label8" runat="server" Text='<%# Eval("ItemName") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Location place: <asp:Label ID="Label9" runat="server" 
                                            Text='<%# Eval("LocationPlace") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Date: <asp:Label ID="Label10" runat="server" 
                                            Text='<%# Eval("DateLostFound") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        Item Description: <asp:Label ID="Label11" runat="server" 
                                            Text='<%# Eval("ItemDescription") %>'></asp:Label>
                                    </td>
                                </tr>
                            </table>
                            <table class="style3">
                                
                            </table>
                            <table class="style3">
                                
                            </table>
                        </td>
                    </tr>
                </table>
                <br />
            </ItemTemplate>
        </asp:DataList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ReportConnectionString30 %>" 
            SelectCommand="SELECT * FROM [it2] WHERE ([ImagePath] = @ImagePath)">
           <SelectParameters>
    <asp:QueryStringParameter Name="ImagePath" QueryStringField="id" Type="String" />
</SelectParameters>

        </asp:SqlDataSource>
    
    </div>

  
    <div>
     <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <!-- Content to be printed -->
                    <center>  <div id="printContent">
                        <h3 style="font-family:  'Bodoni MT';  font-size:  30px;  font-weight:  bold;  font-style:  italic; font-variant:  small-caps;  text-transform:  uppercase;  color:  #000000;  position: static;">Welcome Form View /Print Page</h3>

                         
                    </div>
                    
                    <!-- Print button -->
                    <button type="button" onclick="PrintPanel()">Print</button>
                     <asp:Label ID="Label1" runat="server" Text=""></asp:Label>

               </center>  </div>
            </div>
        </div>
    
    
    </div>







    </form>
</body>
</html>



