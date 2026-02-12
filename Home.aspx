<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="home" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     
    <style type="text/css">
       .style1
        {
            height: 637px;
            
        }
        
        body {
    /* Set body background color */
    background-color:#eeeeee;
    height: 904px;
    background-image: url('');
    }
#menu {
    list-style-type: none;
    margin: 0;
    padding: 0;
    background-color: #C0C0C0; /* Dark green background color */
    overflow: hidden;
    width:1200px;
    height:80px;
}

#menu li {
    float: left;
    width: 167px;
}

#menu a {
    display: block;
    color: white;
    text-align: center;
    padding: 14px 16px;
    text-decoration: none;
}

#menu a:hover {
    background-color: #C0C0C0; /* Light green background color on hover */
    color: black;
}

/* Add styles for each specific menu item */
#menu .dashboard a {
    background-color: #4CAF50;
}

#menu .lost-items a {
    background-color: #FF6347; /* Tomato color */
}

#menu .found-items a {
    background-color: #1E90FF; /* Dodger blue color */
}

#menu .user-management a {
    background-color: #FFD700; /* Gold color */
}

#menu .reports a {
    background-color: #9932CC; /* Dark orchid color */
}

#menu .notifications a {
    background-color: #FFA500; /* Orange color */
}

#menu .user-feedback a {
    background-color: #8B4513; /* Saddle brown color */
}


      </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    

        <table align="center" style="width:700px; height: 899px;">
    <tr>
    <td class="style2">
              <h1 style="width: 1214px; background-color:#C0C0C0; height: 75px;">
              &nbsp;&nbsp;<asp:Image 
                      ID="Image1" runat="server" Height="64px" ImageUrl="~/img/L1.png" 
                  Width="69px" />
                  &nbsp;&nbsp;LOST AND FOUND&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Admin.aspx" 
                      style="color: #000000; font-size: large">log-out</asp:HyperLink>
            &nbsp;<asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/HomePage.aspx" 
                      style="text-decoration: underline; font-size: large; color: #000000">Home</asp:HyperLink>
            </h1>  
           <center>
    <ul id="menu">
       <!-- <li><a href="">Dashboard</a></li>-->
         <li> <a href="Amailtoalluser.aspx">Email to All Users</a></li>
        <li><a href="adminLOFO.aspx" >Lost|Found Items Management</a></li>
        
         <li><a href= "gridRegister.aspx "> UserManagement  </a></li>
      <!--  <li><a href="" style="color:White; font-weight: 700;">Reports</a></li> -->
     
       <!--  <li><a href="Gfeed.aspx" style="color:White; font-weight: 700;">User Feedback</a></li> -->
       <li><a href="Afeed.aspx">User Feedback </a></li>
       <li> <a href="ViewAllComplaintinadmin.aspx">View All Complaints</a></li>
        
    </ul>
</center>

        </td>
    </tr>
   
   <tr style="vertical-align: top;">
    <td class="style1">
        <asp:Image ID="Image2" runat="server" ImageUrl="~/apic/5a.jpg" Width="100%" 
            Height="100%"  />
    </td>
</tr>

    <tr style="height:30px;background-color:#C0C0C0">
    <td>
        <center> 2024 Lost And Found. All Rights Reserved.</center> </td>
    </tr>
    </table>

      </div>
    </form>
</body>
</html>
