<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="Feedback" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Feedback Form</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-image: url('image folder/feed2.jpg'); /* Replace 'image folder/feed2.jpg' with the actual path to your background image */
            background-size: cover;
            background-position: center;
            margin: 0;
            padding: 0;
            color: #333; /* Text color for better contrast */
        }

        .container {
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
            text-align: center;
        }

        h1 {
            font-family: 'Bodoni MT';
            font-size: 28px;
            font-weight: bold;
            font-style: italic;
            font-variant: small-caps;
            text-transform: uppercase;
            color: # Black;
            margin-bottom: 20px;
        }

        label {
            display: inline-block;
            width: 100px;
            text-align: left;
            margin-bottom: 10px;
        }

        input,
        textarea,
        select {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-weight: 700;
        }

        textarea {
            height: 80px;
            resize: none;
        }

        button {
            background-color: #FF0000;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #990000;
        }

        .error-message {
            color: #FF0000;
        }

        .success-message {
            color: green;
        }
        
    /* Common Button Styles */
    .my-button {
        padding: 10px 20px;
        font-size: 16px;
        cursor: pointer;
        border-radius: 5px;
        transition: background-color 0.3s ease, color 0.3s ease;
    }

    /* Default Button Style */
    .my-button-default {
        background-color: Gray;
        color: white;
        border: none;
    }

    /* Hover Effect */
    .my-button:hover {
        background-color: #555; /* Change background color on hover */
        color: white; /* Change text color on hover */
    }

    /* View Feedbacks Button Style */
    .my-button-feedbacks {
        background-color: #3498db;
        color: white;
        border: none;
    }

    /* Go Back Button Style */
    .my-button-goback {
        background-color: #27ae60;
        color: white;
        border: none;
    }
</style>

    
</head>
<body bgcolor="#ECECEC ">
    <form id="form1" runat="server">
        <div class="container">
            <h1>Provide Feedback</h1>
           <div>
    <asp:TextBox ID="TextBox1" runat="server" placeholder="Username"></asp:TextBox>
    <br />
    <asp:TextBox ID="TextBox2" runat="server" placeholder="Email"></asp:TextBox>
    <br />
    <asp:DropDownList ID="DropDownList1" runat="server">
        <asp:ListItem Value="Excellent">5 - Excellent </asp:ListItem>
        <asp:ListItem Value="Very Good">4 - Very Good</asp:ListItem>
        <asp:ListItem Value="Good">3 - Good</asp:ListItem>
        <asp:ListItem Value="Fair">2 - Fair</asp:ListItem>
        <asp:ListItem Value="Poor">1 - Poor </asp:ListItem>
    </asp:DropDownList>
    <br />
    <asp:TextBox ID="TextBox3" runat="server" TextMode="MultiLine" placeholder="Comments"></asp:TextBox>
    <br />
</div>

             
            <div>
               <asp:Button ID="Button1" runat="server" CssClass="my-button my-button-default" onclick="Button1_Click1" Text="Submit" />
<asp:Button ID="Button2" runat="server" CssClass="my-button my-button-feedbacks" onclick="Button2_Click" Text="View Feedbacks" />
<asp:Button ID="Button3" runat="server" CssClass="my-button my-button-goback" Text="Go Back" onclick="Button3_Click" />

                <br />
                <asp:Label ID="Label5" runat="server" Text=" " 
                    style="font-weight: 700; color: #000099"></asp:Label>
                <br />
            </div>
        </div>
    </form>
</body>
</html>
