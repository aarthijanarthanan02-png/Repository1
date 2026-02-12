<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReportItems.aspx.cs" Inherits="ReportItems" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Report Lost or Found Items</title>
    <style type="text/css">
        .style1
        {
            height: 26px;
        }
    </style>  
</head>
<body>
    <form id="form1" runat="server">
        <div><center>
            <h2>Report Lost or Found Items</h2>

         <table>
          <tr><td> 
              Item ID</td>
          <td> 
              <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
              </td></tr>
            <br />

         
          <tr><td>   <label for="ddlItemType">Select Item Type:</label></td>
          <td>  
              <asp:DropDownList ID="DropDownList1" runat="server">
               <asp:ListItem Value="Lost">Lost</asp:ListItem>
                <asp:ListItem Value="Found">Found</asp:ListItem>
              </asp:DropDownList>
              </td></tr>
            <br />

            <tr><td><label for="txtItemName">Item Name:</label></td>
          <td> 
              <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                </td></tr>
            <br />

            <tr><td><label for="txtDetails">Details:</label></td>
           <td> 
               <asp:TextBox ID="TextBox3" runat="server" TextMode="MultiLine"></asp:TextBox>
                </td></tr>
            <br />
            
            <tr><td><label for="txtItemName">Time Found:</label></td>
          <td> 
              <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                </td></tr>
            <br />
            <tr><td class="style1"><label for="txtItemName">Date Found:</label></td>
          <td class="style1"> 
              <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                </td></tr>
            <br />
            <tr><td>
            <label for="fuImage">Upload Image:</label></td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
                </td></tr>
            <br />

            </table> 
            <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
       <br />
            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/ReItemGrid.aspx">View Details</asp:HyperLink></center> </div>

       
    </form>
</body>
</html>
