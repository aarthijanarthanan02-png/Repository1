<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminLOFO.aspx.cs" Inherits="adminLOFO" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            height: 24px;
        }
    </style>
</head>
<body bgcolor="#ECECEC">
   <center>
 <table>
        <tr id="header">
            <th colspan="2" class="style1">
                <h3>Welcome to Lost Or Found Page</h3>
            </th>
        </tr>
        <tr>
            <td colspan="2">

    <form id="form1" runat="server">
    <center>
    <div>
     
    <br />
    <div class="row">
        <div class="col-lg-6">
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black" placeholder="Enter your Name"
                Height="40px"></asp:TextBox>
        </div><br />
      
        <!-- Repeat the pattern for other form elements -->
        <div class="col-lg-6">
            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black" placeholder="Enter your Email ID"
                Height="40px"></asp:TextBox>
        </div>
        <br />
        <div class="col-lg-6">
            <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black" placeholder="Enter your Mobile no"
                Height="40px"></asp:TextBox>
            <br />
             
            
        </div>
        <br />
        <div class="col-lg-6">
            <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black" placeholder="Enter your Address"
                Height="40px"></asp:TextBox>
        </div>
        <br />
        
     
    <div class="col-lg-6">
        <asp:DropDownList ID="DropDownList1" runat="server" Width="334px" Height="40px">
             <asp:ListItem>Select the Place</asp:ListItem>
                                        <asp:ListItem> Tirupathur</asp:ListItem>
                                        <asp:ListItem> Natrampalli</asp:ListItem>
                                        <asp:ListItem> Jolarpet</asp:ListItem>
                                        <asp:ListItem> Vaniyambadi</asp:ListItem>
                                        <asp:ListItem> Ambur</asp:ListItem>
                                        <asp:ListItem> Alangayam</asp:ListItem>
                                        <asp:ListItem>Udayendiram </asp:ListItem>
        </asp:DropDownList>
        <br />
        <br />
    </div>
    <div class="col-lg-6">
        <asp:DropDownList ID="DropDownList3" runat="server" Width="334px" Height="40px">
            <asp:ListItem>Select the Ad Type</asp:ListItem>
            <asp:ListItem>Lost Item</asp:ListItem>
            <asp:ListItem>Found Item</asp:ListItem>
             
        </asp:DropDownList>
        <br />
        <br />
    </div>
    <div class="col-lg-6">
        <asp:DropDownList ID="DropDownList4" runat="server" Width="334px" Height="40px">
            <asp:ListItem>Select the Category</asp:ListItem>
            <asp:ListItem>Automobile</asp:ListItem>
            <asp:ListItem>KEY</asp:ListItem>
            <asp:ListItem>Personal</asp:ListItem>
            <asp:ListItem>ID Card</asp:ListItem>
            <asp:ListItem>Travel-related Items</asp:ListItem>
            <asp:ListItem>Clothing and Accessories</asp:ListItem>
            <asp:ListItem>Children's Items</asp:ListItem>
            <asp:ListItem>Sports and Recreation Equipment</asp:ListItem>
            <asp:ListItem>Electronic Storage Devices</asp:ListItem>
             <asp:ListItem>Miscellaneous</asp:ListItem>
              <asp:ListItem>Other</asp:ListItem>
        </asp:DropDownList>
        <br />
        <br />
    </div>
    <div class="col-lg-6">
        <asp:TextBox ID="TextBox8" runat="server" CssClass="form-control" BackColor="#BBFFFF"
            BorderColor="#CC3300" Width="341px" placeholder="Enter your Item Name" Height="40px"></asp:TextBox>
        
    </div><br />
    <div class="col-lg-6">
        <asp:TextBox ID="TextBox10" runat="server" CssClass="form-control" BackColor="#BBFFFF"
            BorderColor="#CC3300" Width="341px" placeholder="Enter your Location place" Height="40px"></asp:TextBox>
        <br />
        
        <br />
    </div>
    <div class="col-lg-6">
       
        <asp:TextBox ID="TextBox7" runat="server" CssClass="form-control" BackColor="#BBFFFF"
            BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black"
            placeholder="Enter your Date of Lost and Found" Height="40px" TextMode="Date"></asp:TextBox>
         
        <br /><br />
         
    </div>
   
    <div class="col-lg-6">
        <asp:TextBox ID="TextBox9" runat="server" CssClass="form-control" BackColor="#BBFFFF"
            BorderColor="#CC3300" Width="341px" placeholder="Enter your Item Description" Height="40px"
            TextMode="MultiLine"></asp:TextBox>
        <br /> <br />
        <div>
            <asp:FileUpload ID="FileUpload1" runat="server" />
            <br />
            <br />
            <asp:Image ID="Image1" runat="server" Height="42px" Width="44px" 
                ImageUrl="~/img/upload.jpg" />
            &nbsp;&nbsp;
            <asp:Label ID="Label3" runat="server" style="color:Red;" Font-Bold="True" Font-Size="Large"
                Text="Select File to Upload (min 1MB)"></asp:Label>
            <br />
            <br />
            <asp:Label ID="Label4" runat="server" Text=""></asp:Label>
        </div>
         
        <div>
            <asp:Button ID="Button1" runat="server" onclick="Button1_Click" Text="Insert" />
            <asp:Button ID="Button2" runat="server" Text="Del.." onclick="Button2_Click" />
            <asp:Button ID="Button3" runat="server" Text="Update" onclick="Button3_Click" />
            <asp:Button ID="Button4" runat="server" Text="View" onclick="Button4_Click" />
            <br />
            <br />
            <br />
            <asp:Label ID="Label5" runat="server" Text="Enter Name for Update"></asp:Label>
            <asp:TextBox ID="TextBox11" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:GridView ID="GridView1" runat="server">
            </asp:GridView>
            <br />
            <br />
            <br />
        </div>
    </div>
</div>
 
 <asp:Button ID="Button5" runat="server" Text="Back" onclick="Button5_Click" />
    </div></center>
    </form>

    </td>
        </tr>
         
    </table>
       
    </center>
    <p>
        &nbsp;</p>
</body>
</html>
