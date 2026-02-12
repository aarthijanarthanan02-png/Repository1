<%@ Page Language="C#" AutoEventWireup="true" CodeFile="aNotifi.aspx.cs" Inherits="aNotifi" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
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
     <div>
         <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
             DataKeyNames="EmailId" >
             <Columns>
                 <asp:BoundField DataField="EmailId" HeaderText="EmailId" ReadOnly="True" 
                     SortExpression="EmailId" />
                 <asp:BoundField DataField="SenderEmail" HeaderText="SenderEmail" 
                     SortExpression="SenderEmail" />
                 <asp:BoundField DataField="RecipientEmails" HeaderText="RecipientEmails" 
                     SortExpression="RecipientEmails" />
                 <asp:BoundField DataField="Subject" HeaderText="Subject" 
                     SortExpression="Subject" />
                 <asp:BoundField DataField="Body" HeaderText="Body" SortExpression="Body" />
                 <asp:BoundField DataField="SentDateTime" HeaderText="SentDateTime" 
                     SortExpression="SentDateTime" />
             </Columns>
         </asp:GridView>
         <br />
         <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
             ConnectionString="<%$ ConnectionStrings:ReportConnectionString28 %>" 
             SelectCommand="SELECT * FROM [SentEmails]"></asp:SqlDataSource>
     </div>
    </form>
</body>
</html>

