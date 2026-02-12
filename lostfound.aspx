<%@ Page Language="C#" AutoEventWireup="true" CodeFile="lostfound.aspx.cs" Inherits="lostfound" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <link href="LFound.css" rel="stylesheet" type="text/css" />

    <style>
   

    h3 {
        margin: 0; /* Remove margin for the heading */
    }

    li {
        display: inline; /* Display list items inline */
        margin-right: 10px; /* Add spacing between list items */
    }

    a {
        text-decoration: none; /* Remove underline from links */
        color: #ffff; /* Set link color */
    }
</style>

     
     
</head>

 
<body style= "background-image: url('img/bk'); height: 100%; background-repeat: no-repeat;  background-size: cover;>

    <table>
        <tr id="header">
            <th colspan="2">
                <h3>Welcome to Lost Or Found Page</h3>
                <li><center>
                <a href="HomePage.aspx" 
                style="color: #000000; font-weight: bold; font-size: medium; text-decoration: underline blink;">Home</a></center>
                </li>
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
                                        BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black"
                                        placeholder="Enter your Name" Height="40px"></asp:TextBox>
                                </div>
                                <br />
                                <!-- Repeat the pattern for other form elements -->
                                <div class="col-lg-6">
                                    <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                                        BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black"
                                        placeholder="Enter your Email ID" Height="40px"></asp:TextBox>
                                </div>
                                <br />
                                <div class="col-lg-6">
                                    <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                                        BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black"
                                        placeholder="Enter your Mobile no" Height="40px"></asp:TextBox>
                                    <br />
                                </div>
                                <br />
                                <div class="col-lg-6">
                                    <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                                        BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black"
                                        placeholder="Enter your Address" Height="40px"></asp:TextBox>
                                </div>
                                <br />

                                <div class="col-lg-6">
                                    <asp:DropDownList ID="DropDownList1" runat="server" Width="334px" Height="40px">
                                        <asp:ListItem>Select the State</asp:ListItem>
                                        <asp:ListItem>TamilNadu</asp:ListItem>
                                        <asp:ListItem>Jharkhand</asp:ListItem>
                                        <asp:ListItem>Bihar</asp:ListItem>
                                        <asp:ListItem>Delhi</asp:ListItem>
                                        <asp:ListItem>Mumbai</asp:ListItem>
                                        <asp:ListItem>Kolkata</asp:ListItem>
                                        <asp:ListItem></asp:ListItem>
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
                                    <asp:DropDownList ID="DropDownList4" runat="server" Width="334px" Height="40px" 
                                        AutoPostBack="true">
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
                                        BorderColor="#CC3300" Width="341px" placeholder="Enter your Item Name"
                                        Height="40px"></asp:TextBox>
                                </div>
                                <br />
                                <div class="col-lg-6">
                                    <asp:TextBox ID="TextBox10" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                                        BorderColor="#CC3300" Width="341px" placeholder="Enter your Location place"
                                        Height="40px"></asp:TextBox>
                                    <br />
                                    <br />
                                </div>
                                <div class="col-lg-6">
                                    <asp:TextBox ID="TextBox7" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                                        BorderColor="#CC3300" Width="341px" Font-Size="Large" ForeColor="Black"
                                        placeholder="Enter your Date of Lost and Found" Height="40px"></asp:TextBox>
                                    <br />
                                    <br />
                                </div>

                                <div class="col-lg-6">
                                    <asp:TextBox ID="TextBox9" runat="server" CssClass="form-control" BackColor="#BBFFFF"
                                        BorderColor="#CC3300" Width="341px" placeholder="Enter your Item Description"
                                        Height="40px" TextMode="MultiLine"></asp:TextBox>
                                    <br />
                                    <br />
                                    <div>
                                        <asp:FileUpload ID="FileUpload1" runat="server" />
                                        <br />
                                        <br />
                                        <asp:Image ID="Image1" runat="server" Height="42px" Width="44px" 
                                            ImageUrl="~/img/upload.jpg" />
                                        &nbsp;&nbsp;
                                        <asp:Label ID="Label3" runat="server" style="color:Red;" Font-Bold="True"
                                            Font-Size="Large" Text="Select File to Upload (min 1MB)"></asp:Label>
                                        <br />
                                        <br />
                                        <asp:Label ID="Label4" runat="server" Text=""></asp:Label>
                                    </div>

                                    <div>
                                        <asp:Button ID="Button2" runat="server" Text="Submit" Font-Bold="True"
                                            Font-Size="Large" Height="34px" Width="140px" onclick="Button2_Click" />
                                        &nbsp;&nbsp;&nbsp;&nbsp;
                                        <br />
                                        <div>
                                            Register? <a href="Register.aspx" 
                                                style="color: #000000; font-size: small; font-weight: bold">click here </a> or go to 
                                            <a href="HomePage.aspx" 
                                                style="color: #000000; font-weight: bold; font-size: medium">Home</a>
                                        </div>
                                        <br /> <div>
                                        
     <iframe src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d1408984.911991203!2d78.1300151386762!3d12.725960961659297!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sin!4v1707225378237!5m2!1sen!2sin" width="100%" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
  </div>
                                        <br />
                                         
                                    </div>

                                   <p> 
                                       &nbsp;</p>
                                    

                                    <p>
                                        &nbsp;</p> 
                                    <p>
                                        &nbsp;</p>
                                    <br />
                                </div>
                            </div>
                        </div>
                    </center>
                </form>
            </td>
        </tr>
          
    </table>

</body>
</html>
