<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
 
    
    
<head id="Head1" runat="server">
    <title>Contact/Feedback Form</title>
    <link href="css/Contact.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .style1
        {
            width: 206px;
        }
        .style2
        {
            width: 30px;
        }
        .style3
        {
            width: 40px;
        }
        .col-lg-12
        {
            width: 300px;
        }
    </style>
</head>
<body>
    <form id="form2" runat="server">
        <div class="container">
            <div class="row">

              <div class="col-lg-4 col-md-5">
    <table>
        <tr>
            <!-- Address Details -->
            <td style="vertical-align: top;">
                <div class="icon">
                    <span class="lnr lnr-map-marker"></span>
                </div>
            </td>
            <td>
                <div class="desc">
                    <h6 style="font-weight: 500; font-size: xx-large; color: #FF0000">Address</h6>
                    <p style="font-size: large; color: #000000">Lost & Found Ltd. <br />VNB-635601.<br /> </p>
                </div>
            </td>

            <!-- Email Address -->
            <td style="vertical-align: top;" class="style2">
                <div class="icon">
                    <span class="lnr lnr-earth"></span>
                </div>
            </td>
            <td class="style1">
                <div class="desc">
                    <h6 style="font-weight: 500; font-size: xx-large; color: #FF0000">Email Address</h6>
                    <a href="mailto:aarthi1242002@gmail.com">aarthi1242002@gmail.com</a> <br />
                    
                </div>
            </td>

            <!-- Phone Number -->
            <td style="vertical-align: top;" class="style3">
                <div class="icon">
                    <span class="lnr lnr-phone"></span>
                </div>
            </td>
            <td>
                <div class="desc">
                    <h6 style="font-weight: 500; font-size: xx-large; color: #FF0000">Phone Number</h6>
                    <a href="tel:+918270109046">+91-8270109046</a> <br />
                     
                </div>
            </td>
        </tr>
    </table>
</div>




                <div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-md-7">
            <!-- Contact/Feedback Form -->
            <h3 style="font-family: 'Bodoni MT'; font-size: xx-large; font-weight: bold; font-style: italic;
                font-variant: small-caps; text-transform: uppercase; color: #000000; position: static;
                background-color: #C0C0C0; height: 44px; text-align: center;">Welcome to Contact/Feedback</h3>
            <br />
            <br />

            <table>
                <tr>
                    <td style="vertical-align: top;">
                        <div class="col-lg-6">
                            <asp:TextBox ID="TextBox1" runat="server" PlaceHolder="Enter your first name" Height="30px" Width="299px"></asp:TextBox>
                            <br />
                            <br />
                        </div>
                    </td>
                    <td style="vertical-align: top;">
                        <div class="col-lg-6">
                            <asp:TextBox ID="TextBox2" runat="server" PlaceHolder="Enter your last name" Height="30px" Width="301px"></asp:TextBox>
                            <br />
                            <br />
                        </div>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <div class="col-lg-12">
                            <asp:TextBox ID="TextBox3" runat="server" PlaceHolder="Enter your email-id" Height="32px" Width="698px"></asp:TextBox>
                            <br />
                            <br />
                        </div>
                    </td>
                </tr>
                <tr>
                    <td style="vertical-align: top;">
                        <div class="col-lg-6">
                            <asp:TextBox ID="TextBox4" runat="server" PlaceHolder="Enter location" Height="31px" Width="302px"></asp:TextBox>
                            <br />
                            <br />
                        </div>
                    </td>
                    <td style="vertical-align: top;">
                        <div class="col-lg-6">
                            <asp:TextBox ID="TextBox5" runat="server" PlaceHolder="Enter your contact no" Height="30px" Width="300px"></asp:TextBox>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <div class="col-lg-12">
                            <asp:TextBox ID="TextBox6" runat="server" PlaceHolder="Message" TextMode="MultiLine" Width="703px" Height="80px"></asp:TextBox>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <div class="col-lg-12">
                            <br />
                            <asp:Button ID="Button1" runat="server" Text="Send Message" onclick="Button1_Click" />
                            <br />
                            <br />
                            <asp:Label ID="Label1" runat="server" Text=" "></asp:Label>
                            <br />
                            <br />
                        </div>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</div>

            </div>
        



    </div>
    </form>
</body>
</html>
